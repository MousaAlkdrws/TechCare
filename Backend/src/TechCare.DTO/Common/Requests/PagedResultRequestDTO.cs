using System.ComponentModel.DataAnnotations;

namespace TechCare.DTO.Common.Requests;

public record PagedResultRequestDTO(
    
    [Range(1 , int.MaxValue)]
    int PageNumber = 1,
    
    
    [Range(1 , 100)]
    int PageSize = 10
    
);
