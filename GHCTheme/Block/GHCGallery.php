<?php

namespace \Ecell\GHCTheme\Block;

class GHCGallery extends \Magento\Framework\View\Element\Template {

    /**
     * @param \Magento\Framework\View\Element\Template\Context $context
     * @param \Magento\Framework\Registry $registry
     * @param array $data
     */
    public function __construct(
        \Magento\Framework\View\Element\Template\Context $context,
        array $data = []
    ) {
        parent::__construct($context, $data);
    }

    public function getMessage() {
        return 'Hello!';
    }
}
