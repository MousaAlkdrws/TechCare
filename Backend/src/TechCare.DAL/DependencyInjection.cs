using Microsoft.Extensions.DependencyInjection;
using TechCare.DAL.Database;

namespace TechCare.DAL;

public static class DependencyInjection
{

    public static IServiceCollection AddDataAccess(this IServiceCollection services)
    {

        services.AddScoped<DBConnectionFactory>();
        return services;
    }
}

