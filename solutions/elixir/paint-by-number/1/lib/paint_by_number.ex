defmodule PaintByNumber do
  defp loop(count, acc) do
    if Integer.pow(2, acc) < count, do: loop(count, acc + 1), else: acc
  end

  def palette_bit_size(color_count) do
    loop(color_count, 0)
  end

  def empty_picture() do
    <<>>
  end

  def test_picture() do
    <<0::2, 1::2, 2::2, 3::2>>
  end

  def prepend_pixel(picture, color_count, pixel_color_index) do
    <<pixel_color_index::size(palette_bit_size(color_count)), picture::bitstring>>
  end

  def get_first_pixel(picture, color_count) do
    if picture != <<>> do
      bit_size = palette_bit_size(color_count)
      <<value::size(^bit_size), _::bitstring>> = picture
      value
    end
  end

  def drop_first_pixel(picture, color_count) do
    if picture != <<>> do
      bit_size = palette_bit_size(color_count)
      <<_::size(^bit_size), rest::bitstring>> = picture
      rest
    else
      picture
    end
  end

  def concat_pictures(picture1, picture2) do
    <<picture1::bitstring, picture2::bitstring>>
  end
end
