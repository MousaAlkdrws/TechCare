using System.ComponentModel.DataAnnotations;

namespace TechCare.DTO.Customers.Requests;

public sealed record UpdateCustomerRequestDTO
{
    [Required]
    [Range(1, int.MaxValue)]
    public required int CustomerID { get; init; }

    [StringLength(50, MinimumLength = 3)]
    [RegularExpression(@".*\S.*")]
    [Required]
    public required string FirstName { get; init; }

    [Required]
    [StringLength(50, MinimumLength = 3)]
    [RegularExpression(@".*\S.*")]
    public required string LastName { get; init; }

    [Required]
    [StringLength(30, MinimumLength = 9)]
    [Phone]
    public required string Phone { get; init; }

    [AllowedValues('M', 'F')]
    public required char Gender { get; init; }

    private string? _email;
    private string? _address;

    [EmailAddress]
    [StringLength(150)]
    public string? Email
    {
        get => _email;
        set => _email = string.IsNullOrWhiteSpace(value)
            ? null
            : value.Trim();
    }

    [StringLength(500)]
    public string? Address
    {
        get => _address;
        set => _address = string.IsNullOrWhiteSpace(value)
            ? null
            : value.Trim();
    }
}


