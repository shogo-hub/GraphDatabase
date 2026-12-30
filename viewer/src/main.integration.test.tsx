import { screen } from '@testing-library/react'
import { expect, test } from 'vitest'

test('the viewer mounts in the page root', async () => {
  document.body.innerHTML = '<div id="root"></div>'
  await import('./main')

  const heading = await screen.findByRole('heading', { name: 'GraphSearch Viewer' })
  expect(document.getElementById('root')?.contains(heading)).toBe(true)
})
