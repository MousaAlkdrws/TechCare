namespace TechCare.DTO.Customers.Responses;

public record CustomerDetailsResponseDTO(
    
    int CustomerID,
    string FirstName,
    string LastName,
    string Phone,
    bool IsActive,
    char Gender,
    DateOnly CreatedAt,
    string Email,
    string Address
    
);
