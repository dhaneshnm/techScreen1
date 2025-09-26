# Package Sorting System

A Ruby-based package classification system that categorizes packages based on their physical dimensions and weight to determine shipping requirements.

## Overview

This system classifies packages into three categories:
- **STANDARD**: Regular packages that meet standard shipping requirements
- **SPECIAL**: Packages that require special handling due to size or weight
- **REJECTED**: Packages that cannot be shipped due to being both bulky and heavy

## Classification Rules

### Package Categories

#### STANDARD
Packages that meet all of the following criteria:
- Volume ≤ 1,000,000 cm³
- All dimensions (width, height, length) ≤ 150 cm
- Mass ≤ 20 kg

#### SPECIAL
Packages that are either **bulky** OR **heavy** (but not both):

**Bulky** packages have:
- Volume > 1,000,000 cm³, OR
- Any dimension (width, height, or length) > 150 cm

**Heavy** packages have:
- Mass > 20 kg

#### REJECTED
Packages that are both **bulky** AND **heavy**

## Usage

### Basic Usage

```ruby
require_relative 'thoughtful'

# Example: Standard package
result = sort(50, 40, 30, 10)
puts result  # Output: "STANDARD"

# Example: Special package (bulky by volume)
result = sort(100, 100, 101, 5)
puts result  # Output: "SPECIAL"

# Example: Special package (heavy)
result = sort(30, 30, 30, 25)
puts result  # Output: "SPECIAL"

# Example: Rejected package (bulky and heavy)
result = sort(160, 50, 50, 25)
puts result  # Output: "REJECTED"
```

### Function Signature

```ruby
def sort(width, height, length, mass)
```

**Parameters:**
- `width` (Numeric): Package width in centimeters (must be > 0)
- `height` (Numeric): Package height in centimeters (must be > 0)
- `length` (Numeric): Package length in centimeters (must be > 0)
- `mass` (Numeric): Package mass in kilograms (must be > 0)

**Returns:**
- String: `"STANDARD"`, `"SPECIAL"`, or `"REJECTED"`

**Raises:**
- `ArgumentError`: If any parameter is not a positive number

## Input Validation

The system includes comprehensive input validation:

- All parameters must be numeric values
- All parameters must be positive (> 0)
- Invalid inputs will raise an `ArgumentError` with a descriptive message

### Valid Input Examples
```ruby
sort(10, 20, 30, 5)        # Integers
sort(10.5, 20.2, 30.8, 5.1) # Decimals
```

### Invalid Input Examples
```ruby
sort(0, 20, 30, 5)         # Zero width - raises ArgumentError
sort(-5, 20, 30, 5)        # Negative width - raises ArgumentError
sort("10", 20, 30, 5)      # String input - raises ArgumentError
sort(10, 20, 30, nil)      # Nil input - raises ArgumentError
```

## Testing

The file includes comprehensive unit tests using Ruby's MiniTest framework.

### Running Tests

```bash
cd /path/to/project
ruby thoughtful.rb
```

### Test Coverage

The test suite covers:
- ✅ All classification scenarios (STANDARD, SPECIAL, REJECTED)
- ✅ Edge cases at exact limits
- ✅ Input validation for all parameters
- ✅ Various invalid input types
- ✅ Decimal number handling
- ✅ Boundary conditions

**Test Results:**
- 20 test cases
- 21 assertions
- 100% pass rate

## Examples

### Classification Examples

| Width | Height | Length | Mass | Volume | Classification | Reason |
|-------|--------|--------|------|---------|---------------|---------|
| 10 | 10 | 10 | 1 | 1,000 | STANDARD | All limits met |
| 100 | 100 | 101 | 1 | 1,010,000 | SPECIAL | Volume > 1M cm³ |
| 160 | 10 | 10 | 1 | 16,000 | SPECIAL | Width > 150 cm |
| 10 | 10 | 10 | 25 | 1,000 | SPECIAL | Mass > 20 kg |
| 160 | 10 | 10 | 25 | 16,000 | REJECTED | Bulky AND heavy |
| 100 | 100 | 101 | 25 | 1,010,000 | REJECTED | Bulky AND heavy |

### Edge Cases

| Width | Height | Length | Mass | Classification | Note |
|-------|--------|--------|------|---------------|------|
| 150 | 10 | 10 | 1 | STANDARD | Exactly at dimension limit |
| 100 | 100 | 100 | 1 | STANDARD | Exactly at volume limit (1M cm³) |
| 10 | 10 | 10 | 20 | STANDARD | Exactly at mass limit |
| 151 | 10 | 10 | 1 | SPECIAL | Just over dimension limit |
| 10 | 10 | 10 | 20.1 | SPECIAL | Just over mass limit |

## File Structure

```
thoughtful.rb
├── sort() function      # Main classification logic
├── Input validation     # Parameter checking
└── Unit tests          # MiniTest test suite
```

## Requirements

- Ruby 2.0 or higher
- MiniTest (included with Ruby standard library)

## Contributing

When making changes:
1. Ensure all existing tests pass
2. Add tests for new functionality
3. Maintain input validation
4. Update this README if needed

## License

This project is part of a coding challenge implementation.