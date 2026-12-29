using System.ComponentModel.DataAnnotations;
using Microsoft.AspNetCore.Http;
using Microsoft.AspNetCore.Mvc;
using TechCare.BLL.Interfaces.Services;
using TechCare.DTO.Common;
using TechCare.DTO.Common.Requests;
using TechCare.DTO.Customers.Responses;

namespace TechCare.API.Controllers
{
    [Route("api/Customers")]
    [ApiController]
    public class CustomersController : ControllerBase
    {
        private readonly ICustomerService _services;
        
        public CustomersController(ICustomerService services)
        {
            _services = services;
        }

        [HttpGet]
        [ProducesResponseType(typeof(CustomerListResponseDTO), StatusCodes.Status200OK)]
        [ProducesResponseType(typeof(ValidationProblemDetails), StatusCodes.Status400BadRequest)]
        public async Task<ActionResult<PagedResultDTO<CustomerListResponseDTO>>> GetCustomersList(
          [FromQuery]  PagedResultRequestDTO query
        )
        {
            var customersList = await _services.GetCustomersListAsync(query);
            return Ok(customersList);
        }
        
    }
}
