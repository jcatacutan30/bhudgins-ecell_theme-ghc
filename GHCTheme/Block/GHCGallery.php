<?php

namespace \Ecell\GHCTheme\Block;

class GHCGallery extends \Magento\Catalog\Block\Product\View\Gallery {
    /**
     * @param \Magento\Framework\View\Element\Template\Context $context
     * @param \Magento\Framework\Registry $registry
     * @param array $data
     */
    public function __construct(
        \Magento\Framework\View\Element\Template\Context $context,
        \Magento\Framework\Registry $registry,
        array $data = []
    ) {
        parent::__construct($context, $registring, $data);
        echo __("HELL YEAH!");
    }
}
