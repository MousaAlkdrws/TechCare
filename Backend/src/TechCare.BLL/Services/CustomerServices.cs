using TechCare.BLL.Interfaces.Repositories;
using TechCare.BLL.Interfaces.Services;
using TechCare.DTO.Common;
using TechCare.DTO.Common.Requests;
using TechCare.DTO.Customers.Responses;

namespace TechCare.BLL.Services;

public class CustomerServices : ICustomerService
{
    private readonly ICustomerRepository _repository;

    public CustomerServices(ICustomerRepository repository)
    {
        _repository = repository;
    }
    
    public async Task<PagedResultDTO<CustomerListResponseDTO>> GetCustomersListAsync(PagedResultRequestDTO query)
    {
        
        
       return await _repository.GetCustomersListAsync(query);
    }
    
    
    
}
