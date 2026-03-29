package com.insurance.demo;

import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RestController;

import java.time.Instant;
import java.util.LinkedHashMap;
import java.util.Map;

@RestController
public class HelloController {

    @GetMapping("/")
    public Map<String, Object> home() {
        Map<String, Object> response = new LinkedHashMap<>();
        response.put("application", "springboot-secure-app");
        response.put("message", "Hello from the insurance secure delivery demo");
        response.put("timestamp", Instant.now().toString());
        response.put("status", "ok");
        return response;
    }

    @GetMapping("/api/policy")
    public Map<String, Object> policy() {
        Map<String, Object> response = new LinkedHashMap<>();
        response.put("policyId", "POL-123456");
        response.put("product", "Home Insurance");
        response.put("environment", System.getenv().getOrDefault("APP_ENV", "local"));
        response.put("status", "ACTIVE");
        return response;
    }
}