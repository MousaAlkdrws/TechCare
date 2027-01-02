using TechCare.BLL.Interfaces.Repositories;
using TechCare.BLL.Interfaces.Services;
using TechCare.DTO.Common;
using TechCare.DTO.Common.Requests;
using TechCare.DTO.Customers;
using TechCare.DTO.Customers.Requests;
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

    public async Task<DetaildCustomerResponseDTO?> AddCustomerAsync(AddCustomerRequestDTO customerInfo)
    {
        
        return await _repository.AddCustomerAsync(customerInfo);
    }

    public async Task<DetaildCustomerResponseDTO?> UpdateCustomerAsync(UpdateCustomerRequestDTO updatedCustomerInfo)
    {
        
        return await _repository.UpdateCustomerAsync(updatedCustomerInfo);
    }

    public async Task<DetaildCustomerResponseDTO?> GetCustomerInfoAsync(int customerID)
    {
        return await _repository.GetCustomerInfoAsync(customerID);
    }
    
    public async Task<DetaildCustomerResponseDTO?> GetCustomerInfoAsync(string customerName)
    {
        return await _repository.GetCustomerInfoAsync(customerName);
    }
    
    public async Task<DetaildCustomerResponseDTO?> GetCustomerInfoByPhoneAsync(string customerPhone)
    {
        return await _repository.GetCustomerInfoByPhoneAsync(customerPhone);
    }
    
    public Task<bool> DeActivateCustomer(int customerID)
    {
        return _repository.DeActivateCustomer(customerID);
    }

}
