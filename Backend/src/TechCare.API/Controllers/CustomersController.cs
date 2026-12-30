using Microsoft.AspNetCore.Http.HttpResults;
using Microsoft.AspNetCore.Mvc;
using TechCare.BLL.Interfaces.Services;
using TechCare.DTO.Common;
using TechCare.DTO.Common.Requests;
using TechCare.DTO.Customers;
using TechCare.DTO.Customers.Requests;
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
        public async Task<ActionResult<PagedResultDTO<CustomerListResponseDTO>>> GetCustomersListAsync(
          [FromQuery] PagedResultRequestDTO query
        )
        {
            var customersList = await _services.GetCustomersListAsync(query);
            return Ok(customersList);
        }

        [HttpPost]
        [ProducesResponseType(typeof(DetaildCustomerResponseDTO), StatusCodes.Status201Created)]
        [ProducesResponseType(typeof(ValidationProblemDetails), StatusCodes.Status400BadRequest)]
        [ProducesResponseType(typeof(ProblemDetails), StatusCodes.Status500InternalServerError)]
        public async Task<ActionResult<DetaildCustomerResponseDTO>> AddCustomerAsync(
            [FromBody] AddCustomerRequestDTO customerInfo)
        {
            var createdCustomer = await _services.AddCustomerAsync(customerInfo);

            if (createdCustomer is null)
            {
                return Problem(
                    statusCode: StatusCodes.Status500InternalServerError,
                    title: "Internal Server Error",
                    detail: "Failed to create customer."
                );
            }


            return Ok(createdCustomer);
        }

        [HttpPut]
        [ProducesResponseType(typeof(DetaildCustomerResponseDTO), StatusCodes.Status200OK)]
        [ProducesResponseType(typeof(ProblemDetails), StatusCodes.Status404NotFound)]
        [ProducesResponseType(typeof(ValidationProblemDetails), StatusCodes.Status400BadRequest)]
        [ProducesResponseType(typeof(ProblemDetails), StatusCodes.Status500InternalServerError)]
        public async Task<ActionResult<DetaildCustomerResponseDTO>> UpdateCustomerAsync([FromBody] UpdateCustomerRequestDTO updatedCustomerInfo)
        {
            var updatedCustomer = await _services.UpdateCustomerAsync(updatedCustomerInfo);

            if (updatedCustomer is null)
                return NotFound("Not Found");

            return Ok(updatedCustomer);
        }

    }
}
