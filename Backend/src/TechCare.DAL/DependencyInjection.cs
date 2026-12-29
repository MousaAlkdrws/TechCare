using Microsoft.Extensions.DependencyInjection;
using TechCare.BLL.Interfaces.Repositories;
using TechCare.DAL.Database;
using TechCare.DAL.Repositories;

namespace TechCare.DAL;

public static class DependencyInjection
{

    public static IServiceCollection AddDataAccess(this IServiceCollection services)
    {
        services.AddScoped<ICustomerRepository, CustomerRepository>();
        services.AddScoped<DBConnectionFactory>();
        return services;
    }
}

