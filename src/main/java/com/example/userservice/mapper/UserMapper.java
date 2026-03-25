package com.example.userservice.mapper;

import com.example.userservice.dto.request.CreateUserRequest;
import com.example.userservice.dto.request.UpdateUserRequest;
import com.example.userservice.dto.response.UserResponse;
import com.example.userservice.entity.User;
import com.example.userservice.entity.UserStatus;
import org.springframework.stereotype.Component;

import java.util.stream.Collectors;

@Component
public class UserMapper {
    
    public User toEntity(CreateUserRequest request) {
        User user = new User();
        user.setUsername(request.getUsername());
        user.setEmail(request.getEmail());
        user.setPassword(request.getPassword());
        user.setFirstName(request.getFirstName());
        user.setLastName(request.getLastName());
        user.setPhoneNumber(request.getPhoneNumber());
        user.setRole(request.getRole());
        user.setStatus(UserStatus.ACTIVE);
        user.setAcademyId(request.getAcademyId());
        user.setProfileImageUrl(request.getProfileImageUrl());
        user.setAddress(request.getAddress());
        user.setEmergencyContact(request.getEmergencyContact());
        user.setEmergencyPhone(request.getEmergencyPhone());
        return user;
    }
    
    public UserResponse toResponse(User user) {
        UserResponse response = new UserResponse();
        response.setId(user.getId());
        response.setUsername(user.getUsername());
        response.setEmail(user.getEmail());
        response.setFirstName(user.getFirstName());
        response.setLastName(user.getLastName());
        response.setPhoneNumber(user.getPhoneNumber());
        response.setRole(user.getRole());
        response.setStatus(user.getStatus());
        response.setAcademyId(user.getAcademyId());
        response.setProfileImageUrl(user.getProfileImageUrl());
        response.setDateOfBirth(user.getDateOfBirth());
        response.setAddress(user.getAddress());
        response.setEmergencyContact(user.getEmergencyContact());
        response.setEmergencyPhone(user.getEmergencyPhone());
        response.setBatches(user.getBatches().stream()
                .map(batch -> {
                    com.example.userservice.dto.response.BatchResponse batchResponse = new com.example.userservice.dto.response.BatchResponse();
                    batchResponse.setId(batch.getId());
                    batchResponse.setName(batch.getName());
                    batchResponse.setBatchCode(batch.getBatchCode());
                    batchResponse.setDescription(batch.getDescription());
                    batchResponse.setAcademyId(batch.getAcademyId());
                    batchResponse.setCourseId(batch.getCourseId());
                    batchResponse.setMaxCapacity(batch.getMaxCapacity());
                    batchResponse.setCurrentStrength(batch.getCurrentStrength());
                    batchResponse.setStartDate(batch.getStartDate());
                    batchResponse.setEndDate(batch.getEndDate());
                    batchResponse.setStatus(batch.getStatus());
                    batchResponse.setCreatedAt(batch.getCreatedAt());
                    batchResponse.setUpdatedAt(batch.getUpdatedAt());
                    return batchResponse;
                })
                .collect(Collectors.toSet()));
        response.setCreatedAt(user.getCreatedAt());
        response.setUpdatedAt(user.getUpdatedAt());
        return response;
    }
    
    public void updateEntity(User user, UpdateUserRequest request) {
        if (request.getFirstName() != null) {
            user.setFirstName(request.getFirstName());
        }
        if (request.getLastName() != null) {
            user.setLastName(request.getLastName());
        }
        if (request.getEmail() != null) {
            user.setEmail(request.getEmail());
        }
        if (request.getPhoneNumber() != null) {
            user.setPhoneNumber(request.getPhoneNumber());
        }
        if (request.getProfileImageUrl() != null) {
            user.setProfileImageUrl(request.getProfileImageUrl());
        }
        if (request.getAddress() != null) {
            user.setAddress(request.getAddress());
        }
        if (request.getEmergencyContact() != null) {
            user.setEmergencyContact(request.getEmergencyContact());
        }
        if (request.getEmergencyPhone() != null) {
            user.setEmergencyPhone(request.getEmergencyPhone());
        }
    }
}
