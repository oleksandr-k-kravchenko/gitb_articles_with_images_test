# frozen_string_literal: true

require 'rails_helper'

# as you will create decorated class for Postings::Article, you need to transfer your spec as well
RSpec.describe Posting, type: :model do
  # for instance methods you should use #your_method_name
  describe '.article_with_image' do
    # it's too big, you should store it in fixtures
    # and use let instead of variables
    posting_body =  "<p>Hi dear community members,</p>\r\n<p><strong>Spotlight #3</strong>"\
                    "is our latest bi-weekly community digest for you. It covers Cybersecurity, "\
                    "IT and DevOps topics<strong>. </strong>Check it out, join discussions and share "\
                    "your feedback below<strong>!</strong></p>\r\n<figure><img src=\"https://images."\
                    "peerspot.com/image/upload/c_limit,f_auto,q_auto,w_550/bvvrzbv97pp5srg612"\
                    "le16pv99rg.jpg\" data-image=\"27c79574-7aa7-4eea-8515-d2a128698803.jpg\" alt=\"Spotlight"\
                    " #3 - a community digest\"></figure>\r\n<p><strong><br></strong></p>\r\n<h2>Trending"\
                    "</h2>\r\n<ul>\r\n<li><a target=\"_blank\" href=\"https://www.peerspot.com/quest"\
                    "ions/looking-for-an-identity-and-access-management-product-for-an-energy-and-utility-organ"\
                    "ization\">Looking for an Identity and Access Management product for an energy and utility organization</a></li>"

    # use let instead of variables
    # and add proper naming, e.g. expected_result
    response = {
      'alt' => 'Spotlight #3 - a community digest',
      'src' => 'https://images.peerspot.com/image/upload/c_limit,f_auto,q_auto,w_550/bvvrzbv97pp5srg612le16pv99rg.jpg',
      'data-image' => '27c79574-7aa7-4eea-8515-d2a128698803.jpg'
    }

    let(:posting) { insert :posting, body: posting_body, type: 'Article' }

    # you won't need this check
    it 'should be an Article model' do
      expect(posting.type).to eq('Article')
      expect(posting.body).to eq(posting_body)
    end

    # it's better to have subject inside describe block
    # and use "is_expected.to eq(expected_response)"
    it 'should return image attributes from body' do
      expect(posting.article_with_image).to eq(response)
    end
  end
end