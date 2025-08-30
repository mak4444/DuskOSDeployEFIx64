/* Plan 9's Block system
 * Source: http://www.9legacy.org/ 4th release from 2015-01-10
 * Filenames: sys/src/9/port/ucallocb.c
 * License: /licenses/plan9legacy
 */

struct Block {
  Block* next;
  Block* list;
  uchar* rp;       /* first unconsumed byte */
  uchar* wp;       /* first empty byte */
  uchar* lim;      /* 1 past the end of the buffer */
  uchar* base;     /* start of the buffer */
};

#define BLEN ((%<)->wp - (%0)->rp)
#define BALLOC ((%<)->lim - (%0)->base)

Block* allocb(void *a, uint u) {
  Block *b;
  uint addr;

  b = _pad_allot(sizeof(Block));
  b->next = NULL;
  b->list = NULL;
  b->base = b->wp = b->rp = b->lim = a;
  b->lim += u;
  return b;
}
