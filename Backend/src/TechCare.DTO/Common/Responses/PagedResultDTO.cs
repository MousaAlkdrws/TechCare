namespace TechCare.DTO.Common;

public record PagedResultDTO<T>(
    
    int PageNumber,
    int PageSize,
    int TotalItems,
    IEnumerable<T> Items
)
{
    public int TotalPages = TotalItems > 0 ? (TotalItems + PageSize - 1) / PageSize : 0;
}