using System.Data;
using Microsoft.Data.SqlClient;
using TechCare.BLL.Interfaces.Repositories;
using TechCare.DAL.Database;
using TechCare.DTO.Common;
using TechCare.DTO.Common.Requests;
using TechCare.DTO.Customers;
using TechCare.DTO.Customers.Requests;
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
        await using var connection = _connectionFactory.CreateConnection();

        await using var command = new SqlCommand("TechCare.usp_GetAllCustomers", connection)
        {
            CommandType = CommandType.StoredProcedure
        };

        command.Parameters.Add("@PageNumber", sqlDbType: SqlDbType.Int).Value = query.PageNumber;
        command.Parameters.Add("@PageSize", sqlDbType: SqlDbType.Int).Value = query.PageSize;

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
            int customerIDIndex = reader.GetOrdinal("CustomerID");
            int firstNameIndex = reader.GetOrdinal("FirstName");
            int lastNameIndex = reader.GetOrdinal("LastName");
            int phoneIndex = reader.GetOrdinal("Phone");
            int DevicesCountIndex = reader.GetOrdinal("DevicesCount");
            int isActiveIndex = reader.GetOrdinal("IsActive");
            int createdAtIndex = reader.GetOrdinal("CreatedAt");

            while (await reader.ReadAsync())
            {
                customersList.Add(
                         new CustomerListResponseDTO(

                        CustomerID: reader.GetInt32(customerIDIndex),
                        FirstName: reader.GetString(firstNameIndex),
                        LastName: reader.GetString(lastNameIndex),
                        Phone: reader.GetString(phoneIndex),
                        DevicesCount: reader.GetInt32(DevicesCountIndex),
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

    public async Task<DetaildCustomerResponseDTO?> AddCustomerAsync(AddCustomerRequestDTO customerInfo)
    {

        await using var connection = _connectionFactory.CreateConnection();

        await using var command = new SqlCommand("TechCare.usp_AddCustomer", connection)
        {
            CommandType = CommandType.StoredProcedure
        };

        command.Parameters.Add("@FirstName", SqlDbType.NVarChar, 51).Value = customerInfo.FirstName;
        command.Parameters.Add("@LastName", SqlDbType.NVarChar, 51).Value = customerInfo.LastName;
        command.Parameters.Add("@Phone", SqlDbType.NVarChar, 31).Value = customerInfo.Phone;
        command.Parameters.Add("@Gender", SqlDbType.Char, 2).Value = customerInfo.Gender;
        command.Parameters.Add("@Email", SqlDbType.NVarChar, 151).Value
            = (object?)customerInfo.Email ?? DBNull.Value;
        command.Parameters.Add("@Address", SqlDbType.NVarChar, 501).Value
            = (object?)customerInfo.Address ?? DBNull.Value;

        // you can do it like this >>

        // if (customerInfo.Email is null)
        //     command.Parameters.Add("@Email", SqlDbType.NVarChar, 151).Value = DBNull.Value;
        // else
        //     command.Parameters.Add("@Email", SqlDbType.NVarChar, 151).Value = customerInfo.Email;

        // if (customerInfo.Address is null)
        //     command.Parameters.Add("@Address", SqlDbType.NVarChar, 151).Value = DBNull.Value;
        // else
        //     command.Parameters.Add("@Address", SqlDbType.NVarChar, 151).Value = customerInfo.Address;
        //<<

        await connection.OpenAsync();

        await using var reader = await command.ExecuteReaderAsync();

        if (await reader.ReadAsync())
        {
            int customerIDIndex = reader.GetOrdinal("CustomerID");
            int firstNameIndex = reader.GetOrdinal("FirstName");
            int lastNameIndex = reader.GetOrdinal("LastName");
            int phoneIndex = reader.GetOrdinal("Phone");
            int genderIndex = reader.GetOrdinal("Gender");
            int isActiveIndex = reader.GetOrdinal("IsActive");
            int emailIndex = reader.GetOrdinal("Email");
            int addressIndex = reader.GetOrdinal("Address");
            int createdAtIndex = reader.GetOrdinal("CreatedAt");

            return new DetaildCustomerResponseDTO(
                CustomerID: reader.GetInt32(customerIDIndex),
                FirstName: reader.GetString(firstNameIndex),
                LastName: reader.GetString(lastNameIndex),
                Phone: reader.GetString(phoneIndex),
                Gender: reader.GetString(genderIndex)[0],
                IsActive: reader.GetBoolean(isActiveIndex),
                Email: reader.IsDBNull(emailIndex) ? null : reader.GetString(emailIndex),
                Address: reader.IsDBNull(addressIndex) ? null : reader.GetString(addressIndex),
                CreatedAt: DateOnly.FromDateTime(reader.GetDateTime(createdAtIndex))
            );
        }

        return null;
    }

    public async Task<DetaildCustomerResponseDTO?> UpdateCustomerAsync(UpdateCustomerRequestDTO updatedCustomerInfo)
    {

        await using var connection = _connectionFactory.CreateConnection();

        await using var command = new SqlCommand()
        {
            CommandType = CommandType.StoredProcedure,
            Connection = connection,
            CommandText = "TechCare.usp_UpdateCustomer"
        };

        command.Parameters.Add("@CustomerID", SqlDbType.Int).Value = updatedCustomerInfo.CustomerID;
        command.Parameters.Add("@FirstName", SqlDbType.NVarChar, 51).Value = updatedCustomerInfo.FirstName;
        command.Parameters.Add("@LastName", SqlDbType.NVarChar, 51).Value = updatedCustomerInfo.LastName;
        command.Parameters.Add("@Phone", SqlDbType.NVarChar, 31).Value = updatedCustomerInfo.Phone;
        command.Parameters.Add("@Gender", SqlDbType.Char, 1).Value = updatedCustomerInfo.Gender;
        command.Parameters.Add("@Email", SqlDbType.NVarChar, 150).Value = (object?)updatedCustomerInfo.Email ?? DBNull.Value;
        command.Parameters.Add("@Address", SqlDbType.NVarChar, 501).Value = (object?)updatedCustomerInfo.Address ?? DBNull.Value;

        await connection.OpenAsync();

        await using var reader = await command.ExecuteReaderAsync();

        if (await reader.ReadAsync())
        {
            int customerIDIndex = reader.GetOrdinal("CustomerID");
            int firstNameIndex = reader.GetOrdinal("FirstName");
            int lastNameIndex = reader.GetOrdinal("LastName");
            int phoneIndex = reader.GetOrdinal("Phone");
            int genderIndex = reader.GetOrdinal("Gender");
            int isActiveIndex = reader.GetOrdinal("IsActive");
            int emailIndex = reader.GetOrdinal("Email");
            int addressIndex = reader.GetOrdinal("Address");
            int createdAtIndex = reader.GetOrdinal("CreatedAt");

            return new DetaildCustomerResponseDTO(
                CustomerID: reader.GetInt32(customerIDIndex),
                FirstName: reader.GetString(firstNameIndex),
                LastName: reader.GetString(lastNameIndex),
                Phone: reader.GetString(phoneIndex),
                Gender: reader.GetString(genderIndex)[0],
                IsActive: reader.GetBoolean(isActiveIndex),
                Email: reader.IsDBNull(emailIndex) ? null : reader.GetString(emailIndex),
                Address: reader.IsDBNull(addressIndex) ? null : reader.GetString(addressIndex),
                CreatedAt: DateOnly.FromDateTime(reader.GetDateTime(createdAtIndex))
            );
        }

        return null;
    }
}
