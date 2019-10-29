var config = {
    paths: {
        slick: 'js/slick.min'
    },
    shim: {
        slick: {
            deps: ['jquery']
        }
    },
    map: {
        '*': {
            "Magento_Swatches/js/swatch-renderer" :
                  "Magento_Swatches/js/swatch-renderer"
        }
    }
};
