package com.example.userservice.mapper;

import com.example.userservice.dto.request.CreateBatchRequest;
import com.example.userservice.dto.response.BatchResponse;
import com.example.userservice.entity.Batch;
import org.springframework.stereotype.Component;

@Component
public class BatchMapper {
    
    public Batch toEntity(CreateBatchRequest request) {
        Batch batch = new Batch();
        batch.setName(request.getName());
        batch.setBatchCode(request.getBatchCode());
        batch.setDescription(request.getDescription());
        batch.setAcademyId(request.getAcademyId());
        batch.setCourseId(request.getCourseId());
        batch.setMaxCapacity(request.getMaxCapacity());
        batch.setCurrentStrength(0);
        batch.setStatus(request.getStatus() != null ? request.getStatus() : "ACTIVE");
        return batch;
    }
    
    public BatchResponse toResponse(Batch batch) {
        BatchResponse response = new BatchResponse();
        response.setId(batch.getId());
        response.setName(batch.getName());
        response.setBatchCode(batch.getBatchCode());
        response.setDescription(batch.getDescription());
        response.setAcademyId(batch.getAcademyId());
        response.setCourseId(batch.getCourseId());
        response.setMaxCapacity(batch.getMaxCapacity());
        response.setCurrentStrength(batch.getCurrentStrength());
        response.setStartDate(batch.getStartDate());
        response.setEndDate(batch.getEndDate());
        response.setStatus(batch.getStatus());
        response.setCreatedAt(batch.getCreatedAt());
        response.setUpdatedAt(batch.getUpdatedAt());
        return response;
    }
}
