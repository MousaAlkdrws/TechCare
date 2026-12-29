using System.Data;

using Microsoft.Data.SqlClient;
using TechCare.BLL.Interfaces.Repositories;
using TechCare.DAL.Database;
using TechCare.DTO.Common;
using TechCare.DTO.Common.Requests;
using TechCare.DTO.Customers.Responses;
namespace TechCare.DAL.Repositories;

public class CustomerRepository : ICustomerRepository
{

    private readonly DBConnectionFactory _connectionFactory;

    public CustomerRepository(DBConnectionFactory connectionFactory)
    {
        _connectionFactory = connectionFactory;
    }

    public async Task<PagedResultDTO<CustomerListResponseDTO>> GetCustomersListAsync(PagedResultRequestDTO query)
    {
        await using var connection = _connectionFactory.GetConnection();

        await using var command = new SqlCommand("TechCare.usp_GetAllCustomers", connection)
        {
            CommandType = CommandType.StoredProcedure
        };

        command.Parameters.Add( "@PageNumber", sqlDbType: SqlDbType.Int).Value = query.PageNumber;
        command.Parameters.Add( "@PageSize", sqlDbType: SqlDbType.Int).Value = query.PageSize;

        var totalCustomersParam = new SqlParameter("@TotalCustomers", SqlDbType.Int)
        {
            Direction = ParameterDirection.Output
        };

        command.Parameters.Add(totalCustomersParam);
        
        await connection.OpenAsync();
        
        // await here will do like that in dispose method => reader.DisposeAsync()
        
        var customersList = new List<CustomerListResponseDTO>();
        
        await using (var reader = await command.ExecuteReaderAsync())
        {
            int customerIDIndex   = reader.GetOrdinal("CustomerID");
            int firstNameIndex    = reader.GetOrdinal("FirstName");
            int lastNameIndex     = reader.GetOrdinal("LastName");
            int phoneIndex        = reader.GetOrdinal("Phone");
            int isActiveIndex     = reader.GetOrdinal("IsActive");
            int createdAtIndex    = reader.GetOrdinal("CreatedAt");
            
            while (await reader.ReadAsync())
            {
                customersList.Add(
                         new CustomerListResponseDTO(

                        CustomerID: reader.GetInt32(customerIDIndex),
                        FirstName: reader.GetString(firstNameIndex),
                        LastName: reader.GetString(lastNameIndex),
                        Phone: reader.GetString(phoneIndex),
                        IsActive: reader.GetBoolean(isActiveIndex),
                        CreatedAt: DateOnly.FromDateTime(reader.GetDateTime(createdAtIndex))
                    )
                );
            }
        }

        // await reader.DisposeAsync();
        
        return new PagedResultDTO<CustomerListResponseDTO>(
            PageNumber: query.PageNumber,
            PageSize: query.PageSize,
            TotalItems: (totalCustomersParam.Value == DBNull.Value ? 0 : (int)totalCustomersParam.Value),
            Items: customersList
        );
    }
}
