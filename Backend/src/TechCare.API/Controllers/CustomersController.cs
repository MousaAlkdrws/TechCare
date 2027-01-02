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
        [ProducesResponseType(typeof(PagedResultDTO<CustomerListResponseDTO>), StatusCodes.Status200OK)]
        [ProducesResponseType(typeof(ValidationProblemDetails), StatusCodes.Status400BadRequest)]
        public async Task<ActionResult<PagedResultDTO<CustomerListResponseDTO>>> GetCustomersListAsync(
          [FromQuery] PagedResultRequestDTO query
        )
        {
            var customersList = await _services.GetCustomersListAsync(query);
            return Ok(customersList);
        }


        [HttpGet("{customerID:int}")]
        [ProducesResponseType(typeof(DetaildCustomerResponseDTO), StatusCodes.Status200OK)]
        [ProducesResponseType(typeof(ValidationProblemDetails), StatusCodes.Status400BadRequest)]
        [ProducesResponseType(typeof(ProblemDetails), StatusCodes.Status404NotFound)]
        [ProducesResponseType(typeof(ProblemDetails), StatusCodes.Status500InternalServerError)]
        public async Task<ActionResult<DetaildCustomerResponseDTO>> GetCustomerInfo([FromRoute] int customerID)
        {
            if (customerID < 1)
            {
                ModelState.AddModelError(key: nameof(customerID), errorMessage: "Customer ID must be at least 1.");
                return ValidationProblem(ModelState);
            }

            var customerInfo = await _services.GetCustomerInfoAsync(customerID);

            if (customerInfo is null)
                return Problem(statusCode: StatusCodes.Status404NotFound,
                            title: "Customer not found");


            return Ok(customerInfo);
        }


        [HttpGet("ByName/{customerName}")]
        [ProducesResponseType(typeof(DetaildCustomerResponseDTO), StatusCodes.Status200OK)]
        [ProducesResponseType(typeof(ValidationProblemDetails), StatusCodes.Status400BadRequest)]
        [ProducesResponseType(typeof(ProblemDetails), StatusCodes.Status404NotFound)]
        [ProducesResponseType(typeof(ProblemDetails), StatusCodes.Status500InternalServerError)]
        public async Task<ActionResult<DetaildCustomerResponseDTO>> GetCustomerInfo([FromRoute] string customerName)
        {
            if (string.IsNullOrWhiteSpace(customerName))
            {
                ModelState.AddModelError(key: nameof(customerName), errorMessage: "Name must contain value");
                return ValidationProblem(modelStateDictionary: ModelState);
            }


            var customerInfo = await _services.GetCustomerInfoAsync(customerName);

            if (customerInfo is null)
                return Problem(
                        statusCode: StatusCodes.Status404NotFound,
                        title: "Customer not found",
                        instance: HttpContext.Request.Path
                );

            return Ok(customerInfo);
        }


        [HttpGet("ByPhone/{customerPhone}")]
        [ProducesResponseType(typeof(DetaildCustomerResponseDTO), StatusCodes.Status200OK)]
        [ProducesResponseType(typeof(ValidationProblemDetails), StatusCodes.Status400BadRequest)]
        [ProducesResponseType(typeof(ProblemDetails), StatusCodes.Status404NotFound)]
        [ProducesResponseType(typeof(ProblemDetails), StatusCodes.Status500InternalServerError)]
        public async Task<ActionResult<DetaildCustomerResponseDTO>> GetCustomerInfoByPhone([FromRoute] string customerPhone)
        {
            if (string.IsNullOrWhiteSpace(customerPhone))
            {
                ModelState.AddModelError(key: nameof(customerPhone), errorMessage: "Phone number cannot be empty");
                return ValidationProblem(ModelState);
            }

            var customerInfo = await _services.GetCustomerInfoByPhoneAsync(customerPhone);

            if (customerInfo is null)
                return Problem(
                    statusCode: StatusCodes.Status404NotFound,
                    title: "Custtomer not found",
                    instance: HttpContext.Request.Path
                );

            return Ok(customerInfo);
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

            return CreatedAtAction(
                nameof(GetCustomerInfo),
                new { customerID = createdCustomer.CustomerID },
                createdCustomer
                );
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
                return Problem(
                    statusCode: StatusCodes.Status404NotFound,
                    title: "Customer not found"
                );

            return Ok(updatedCustomer);
        }


        [HttpPatch("DeActivate/{customerID:int}")]
        [ProducesResponseType(StatusCodes.Status204NoContent)]
        [ProducesResponseType(typeof(ProblemDetails), StatusCodes.Status404NotFound)]
        [ProducesResponseType(typeof(ValidationProblemDetails), StatusCodes.Status400BadRequest)]
        [ProducesResponseType(typeof(ProblemDetails), StatusCodes.Status500InternalServerError)]
        public async Task<IActionResult> DeActivateCustomer([FromRoute] int customerID)
        {
            if (customerID < 1)
                return BadRequest(new ValidationProblemDetails(new Dictionary<string, string[]>
                {
                    [nameof(customerID)] = ["Customer ID must be greater than 0."]
                }));

            bool result = await _services.DeActivateCustomer(customerID);

            if (!result)
            {
                return Problem(
                    statusCode: StatusCodes.Status404NotFound,
                    title: "Customer not found"
                );
            }

            return NoContent();
        }
    }
}
