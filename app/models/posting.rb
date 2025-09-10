class Posting < ApplicationRecord
  # setup rubocop to avoid strange aligning
  belongs_to :author, class_name: 'User', foreign_key: 'user_id'
  belongs_to :editor, class_name: 'User', foreign_key: 'editor_id'

  # Article / ProductReview / Question models are on the same level in namespace with Posting
  # they should be separated with own STI namespace,
  # e.g. Postings::Article / Postings::ProductReview / Postings::Question

  # 1. the method is called in the way it must return some article with image, not some type
  #    => so please rename the method
  def article_with_image
    # 2. STI helps to avoid such "if"s, so consider creating base method in Posting, and custom version for each class
    # 3. The task is to have this logic only for Postings::Article, so transfer it to Postings::Article model
    #    and delete this line
    return type if type != 'Article'

    # 4. The logic is related only to UI part, it's View in MVC, so you need to transfer it to some decorator level
    # 5. the following lines do incorrect behaviour:
    #    => the method must return nil if there is not any image
    #    => if image is found it should return hash with keys: 'src', 'alt', 'data-image'
    figure_start = body.index('<figure')
    figure_end = body.index('</figure>')
    return "#{figure_start}_#{figure_end}" if figure_start.nil? || figure_end.nil?

    image_tags = body[figure_start...figure_end + 9]
    return 'not include <img' unless image_tags.include?('<img')

    posting_image_params(image_tags)
  end

  private

  def posting_image_params(html)
    # it should be separate private method
    tag_parse = -> (image, att) { image.match(/#{att}="(.+?)"/) }
    tag_attributes = {}

    # move the list of attributes to constant
    # you can use each_with_object in your case
    %w[alt src data-image].each do |attribute|
      data = tag_parse.(html, attribute)
      # add tag_attribute only if it's value is not empty;
      # e.g. "tag_attributes[attribute] = data if data && data[1].present?"
      unless data.nil?
        tag_attributes[attribute] = data[1] unless data.size < 2
      end
    end
    # tag_parse
    tag_attributes
  end
end