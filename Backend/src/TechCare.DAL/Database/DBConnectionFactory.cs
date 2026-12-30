using Microsoft.Data.SqlClient;
using Microsoft.Extensions.Configuration;


namespace TechCare.DAL.Database;

public class DBConnectionFactory
{
    private readonly string _connectionString;

    public DBConnectionFactory(IConfiguration configuration)
    {
        _connectionString = configuration.GetConnectionString("TechCareConnectionString")!;
        if (_connectionString is null)
            throw new ArgumentException("Connection string is null", _connectionString);
    }

    public SqlConnection CreateConnection()
    {
        return new SqlConnection(_connectionString);
    }
    
}
