using TechCare.DTO.Common;
using TechCare.DTO.Common.Requests;
using TechCare.DTO.Customers.Responses;

namespace TechCare.BLL.Interfaces.Services;

public interface ICustomerService
{
    Task<PagedResultDTO<CustomerListResponseDTO>> GetCustomersListAsync(PagedResultRequestDTO query);
}
