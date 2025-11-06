module.exports = {
  title: 'Whanos — Documentation',
  description: "Documentation du dépôt Whanos — Ansible, images, exemples d'apps",
  lang: 'fr-FR',
  themeConfig: {
    nav: [
      { text: 'Guide', link: '/guide' },
      { text: 'Structure', link: '/structure' },
      { text: 'Exemples', link: '/whanos_tests' }
    ],
    sidebar: {
      '/': [
        { text: 'Accueil', link: '/' },
        { text: 'Guide', link: '/guide' },
        { text: 'Structure du dépôt', link: '/structure' },
        { text: 'Exemples (whanos_tests)', link: '/whanos_tests' }
      ]
    }
  }
};
