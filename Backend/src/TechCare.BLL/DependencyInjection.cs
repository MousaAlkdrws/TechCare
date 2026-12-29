using Microsoft.Extensions.DependencyInjection;
using TechCare.BLL.Interfaces.Services;
using TechCare.BLL.Services;

namespace TechCare.BLL;

public static class DependencyInjection
{

    public static IServiceCollection AddBusiness(this IServiceCollection services)
    {
        services.AddScoped<ICustomerService, CustomerServices>();
        return services;
    }
}
