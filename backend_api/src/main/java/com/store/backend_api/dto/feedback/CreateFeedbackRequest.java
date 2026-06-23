package com.store.backend_api.dto.feedback;

import lombok.Getter;
import lombok.Setter;

@Getter
@Setter
public class CreateFeedbackRequest {

    private Long orderId;

    private Integer rating;

    private String comment;
}