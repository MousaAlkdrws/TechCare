using TechCare.DTO.Common;
using TechCare.DTO.Common.Requests;
using TechCare.DTO.Customers.Responses;

namespace TechCare.BLL.Interfaces.Repositories;

public interface ICustomerRepository
{
    Task<PagedResultDTO<CustomerListResponseDTO>> GetCustomersListAsync(PagedResultRequestDTO query);
}
