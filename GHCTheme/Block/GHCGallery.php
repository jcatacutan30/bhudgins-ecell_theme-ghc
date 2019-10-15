<?php

namespace \Ecell\GHCTheme\Block;

class GHCGallery extends extends \Magento\Framework\View\Element\Template
{
    public function __construct(
        \Magento\Framework\View\Element\Template\Context $context
    )
    {
        parent::__construct($context);
    }

    public function getMessage() {
        return __('Hello!');
    }
}
