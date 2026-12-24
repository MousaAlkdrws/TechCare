namespace TechCare.DTO.Commen;

public record PagedResultDTO<T>(
    
    int PageNumber,
    int PageSize,
    int TotalPages,
    int TotalRecords,
    List<T> Items
    
);
