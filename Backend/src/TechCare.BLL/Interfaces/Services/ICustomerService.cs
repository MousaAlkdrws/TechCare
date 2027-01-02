using TechCare.DTO.Common;
using TechCare.DTO.Common.Requests;
using TechCare.DTO.Customers;
using TechCare.DTO.Customers.Requests;
using TechCare.DTO.Customers.Responses;

namespace TechCare.BLL.Interfaces.Services;

public interface ICustomerService
{
    Task<PagedResultDTO<CustomerListResponseDTO>> GetCustomersListAsync(PagedResultRequestDTO query);
    
    Task<DetaildCustomerResponseDTO?> AddCustomerAsync(AddCustomerRequestDTO customerInfo);
    
    Task<DetaildCustomerResponseDTO?> UpdateCustomerAsync(UpdateCustomerRequestDTO updatedCustomerInfo);
    
    Task<DetaildCustomerResponseDTO?> GetCustomerInfoAsync(int customerID); 
    
    Task<DetaildCustomerResponseDTO?> GetCustomerInfoAsync(string customerName);
    
    Task<DetaildCustomerResponseDTO?> GetCustomerInfoByPhoneAsync(string customerPhone);
    
    Task<bool> DeActivateCustomer(int customerID);
    
}
