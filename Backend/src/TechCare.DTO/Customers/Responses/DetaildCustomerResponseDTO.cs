namespace TechCare.DTO.Customers.Responses;

public record DetaildCustomerResponseDTO(
    
    int CustomerID,
    string FirstName,
    string LastName,
    string Phone,
    char Gender,
    bool IsActive,
    string? Email,
    string? Address,
    DateOnly CreatedAt
    
);
