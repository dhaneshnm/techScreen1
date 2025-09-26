#!/usr/bin/env ruby
# parameter: width, height, length, mass
# width, height, length: in cm
# mass: in kg
# return: STANDARD, REJECTED, or SPECIAL
def sort(width, height, length, mass)
    # Input validation
    raise ArgumentError, "Width must be a positive number" unless width.is_a?(Numeric) && width > 0
    raise ArgumentError, "Height must be a positive number" unless height.is_a?(Numeric) && height > 0
    raise ArgumentError, "Length must be a positive number" unless length.is_a?(Numeric) && length > 0
    raise ArgumentError, "Mass must be a positive number" unless mass.is_a?(Numeric) && mass > 0
    
    volume_limit = 1000000
    dimension_limit = 150
    mass_limit = 20
    volume = width * height * length
    is_bulky = volume > volume_limit || width > dimension_limit || height > dimension_limit || length > dimension_limit
    is_heavy = mass > mass_limit

    if is_bulky && is_heavy
        return "REJECTED"
    elsif is_bulky || is_heavy
        return "SPECIAL"
    else
        return "STANDARD"
    end
end

# Unit Tests
require 'minitest/autorun'

class TestSortMethod < Minitest::Test
    # Test STANDARD cases
    def test_standard_package
        # Small package with light weight
        assert_equal "STANDARD", sort(10, 10, 10, 1)
        # Package at the edge of limits but not exceeding
        assert_equal "STANDARD", sort(50, 50, 39, 19)
    end
    
    # Test SPECIAL cases - bulky only
    def test_special_bulky_by_volume
        # Volume > 1,000,000 cm³ but light weight
        assert_equal "SPECIAL", sort(100, 100, 101, 1)
    end
    
    def test_special_bulky_by_width
        # Width > 150 cm but light weight
        assert_equal "SPECIAL", sort(151, 10, 10, 1)
    end
    
    def test_special_bulky_by_height
        # Height > 150 cm but light weight
        assert_equal "SPECIAL", sort(10, 151, 10, 1)
    end
    
    def test_special_bulky_by_length
        # Length > 150 cm but light weight
        assert_equal "SPECIAL", sort(10, 10, 151, 1)
    end
    
    # Test SPECIAL cases - heavy only
    def test_special_heavy_only
        # Mass > 20 kg but small dimensions
        assert_equal "SPECIAL", sort(10, 10, 10, 21)
    end
    
    # Test REJECTED cases - both bulky and heavy
    def test_rejected_bulky_volume_and_heavy
        # Volume > 1,000,000 cm³ and mass > 20 kg
        assert_equal "REJECTED", sort(100, 100, 101, 21)
    end
    
    def test_rejected_bulky_dimension_and_heavy
        # One dimension > 150 cm and mass > 20 kg
        assert_equal "REJECTED", sort(151, 10, 10, 21)
    end
    
    # Test edge cases at exact limits
    def test_edge_case_volume_limit
        # Exactly at volume limit (1,000,000 cm³) - should be STANDARD
        assert_equal "STANDARD", sort(100, 100, 100, 1)
    end
    
    def test_edge_case_dimension_limit
        # Exactly at dimension limit (150 cm) - should be STANDARD
        assert_equal "STANDARD", sort(150, 10, 10, 1)
    end
    
    def test_edge_case_mass_limit
        # Exactly at mass limit (20 kg) - should be STANDARD
        assert_equal "STANDARD", sort(10, 10, 10, 20)
    end
    
    # Test input validation
    def test_invalid_width_zero
        assert_raises(ArgumentError, "Width must be a positive number") do
            sort(0, 10, 10, 1)
        end
    end
    
    def test_invalid_width_negative
        assert_raises(ArgumentError, "Width must be a positive number") do
            sort(-5, 10, 10, 1)
        end
    end
    
    def test_invalid_width_string
        assert_raises(ArgumentError, "Width must be a positive number") do
            sort("invalid", 10, 10, 1)
        end
    end
    
    def test_invalid_height_zero
        assert_raises(ArgumentError, "Height must be a positive number") do
            sort(10, 0, 10, 1)
        end
    end
    
    def test_invalid_length_negative
        assert_raises(ArgumentError, "Length must be a positive number") do
            sort(10, 10, -1, 1)
        end
    end
    
    def test_invalid_mass_zero
        assert_raises(ArgumentError, "Mass must be a positive number") do
            sort(10, 10, 10, 0)
        end
    end
    
    def test_invalid_mass_nil
        assert_raises(ArgumentError, "Mass must be a positive number") do
            sort(10, 10, 10, nil)
        end
    end
    
    # Test with decimal values
    def test_decimal_values_standard
        assert_equal "STANDARD", sort(10.5, 10.2, 10.8, 5.5)
    end
    
    def test_decimal_values_special
        assert_equal "SPECIAL", sort(10.1, 10.1, 10.1, 20.1)
    end
end