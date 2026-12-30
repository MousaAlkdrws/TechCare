using System.Runtime.Serialization;

namespace TechCare.DTO.Customers.Responses;


public record CustomerListResponseDTO(
    int CustomerID,
    string FirstName,
    string LastName,
    string Phone,
    int DevicesCount,
    bool IsActive,
    DateOnly CreatedAt
)

{
    public readonly string FullName = (FirstName + LastName).Trim();
};

