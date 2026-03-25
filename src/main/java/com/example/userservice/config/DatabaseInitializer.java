package com.example.userservice.config;

import org.springframework.boot.autoconfigure.jdbc.DataSourceProperties;
import org.springframework.context.ApplicationListener;
import org.springframework.context.event.ContextRefreshedEvent;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Component;
import org.springframework.core.env.Environment;

import javax.sql.DataSource;

@Component
public class DatabaseInitializer implements ApplicationListener<ContextRefreshedEvent> {

    private final DataSourceProperties dataSourceProperties;
    private final Environment environment;

    public DatabaseInitializer(DataSourceProperties dataSourceProperties, Environment environment) {
        this.dataSourceProperties = dataSourceProperties;
        this.environment = environment;
    }

    @Override
    public void onApplicationEvent(ContextRefreshedEvent event) {
        // Only run once at startup and skip during tests
        if (event.getApplicationContext().getParent() == null && 
            !environment.matchesProfiles("test")) {
            initializeDatabase();
        }
    }

    private void initializeDatabase() {
        try {
            String jdbcUrl = dataSourceProperties.getUrl();
            
            // Skip if not PostgreSQL (e.g., H2 during tests)
            if (!jdbcUrl.contains("postgresql")) {
                return;
            }
            
            String username = dataSourceProperties.getUsername();
            String password = dataSourceProperties.getPassword();
            
            // Extract database name and create postgres connection URL
            String dbName = extractDatabaseName(jdbcUrl);
            String postgresUrl = jdbcUrl.replaceAll("/" + dbName + "$", "/postgres");
            
            System.out.println("Checking database existence: " + dbName);
            
            // Connect to postgres database to create the target database if needed
            DataSource postgresDataSource = dataSourceProperties
                    .initializeDataSourceBuilder()
                    .url(postgresUrl)
                    .build();

            JdbcTemplate postgresJdbcTemplate = new JdbcTemplate(postgresDataSource);
            
            // Check if database exists
            Integer dbCount = postgresJdbcTemplate.queryForObject(
                "SELECT COUNT(*) FROM pg_database WHERE datname = '" + dbName + "'", 
                Integer.class);
            
            if (dbCount == 0) {
                System.out.println("Creating database " + dbName + "...");
                postgresJdbcTemplate.execute("CREATE DATABASE " + dbName);
                System.out.println("Database " + dbName + " created successfully");
            } else {
                System.out.println("Database " + dbName + " already exists");
            }
            
        } catch (Exception e) {
            System.err.println("Failed to initialize database: " + e.getMessage());
            e.printStackTrace();
        }
    }
    
    private String extractDatabaseName(String jdbcUrl) {
        // Extract database name from JDBC URL
        // jdbc:postgresql://localhost:5433/user_service_db -> user_service_db
        int lastSlash = jdbcUrl.lastIndexOf('/');
        return lastSlash != -1 ? jdbcUrl.substring(lastSlash + 1) : "";
    }
}
