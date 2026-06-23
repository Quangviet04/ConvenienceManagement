package com.store.backend_api.dto.feedback;

import lombok.*;

@Getter
@Setter
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class FeedbackResponse {

    private Long feedbackId;

    private Long orderId;

    private Integer rating;

    private String comment;
}