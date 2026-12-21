
require 'test_helper'

class OffsetTest < Minitest::Test
  def test_offset_numeric
    assert_equal({r: 2}, square(10).offset(2).attributes)
  end

  def test_offset_scad
    o = SolidRubyObject.new
    exp = "offset(chamfer = true, delta = 2){\n}"

    assert_equal exp, o.offset(d: 2, c: true).to_rubyscad
  end
end
