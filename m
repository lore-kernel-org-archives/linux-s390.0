Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796678513;
	b=htmUl3yScni4iAdu+Ozh5KZFCV8BipodAKTQvYWZCnTNKaD+1U1Lkc+C7eOBk7kV7M5X
	 THQ0bAe7eWW6T6FYrDITkRgwH24G7XcpifumMeXNZ++8hNUd7WERwRaSrexP/gT6BeyKf
	 ywt7N3VE7qO/kc/J3xdPs/bhXPhKZNU1emzj1Fz3gkbe36mQcLE9Vx+fsrRPdf4zREW2v
	 gFEtWqMAHW9IzgZ+XJx0Z//guZx+F+jqvlS87jFSwCs9ew/zsrcwauTbZBm4VqGxk4muZ
	 mD3ofxg4WhyYgbKBSuh6fl0u0TLNOHk9IaIv61ELqYZ3lxXdFvnrfFKWUh9oX+MMyiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796678513;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=/SLj9g9cT0AI5BwTOLJcOlDfKPzYKXnNaYo0IYjwCuc=;
	b=0Y+cZamjGeQOxJ0DFOo9UcgRDhehHtp7hW0Tbi3VlxaasfoDGCZTJbgzpqGICfXTuQ/H
	 ntOacLov3UVRNL7RHXL08AhicyEUet4V9AhJZ0s6W5rsU8rEqZ8POh+PphnqOxbfHzwlq
	 eCI+5+2HlROQrxtOXJnOVeRJlFj4L6pLJU3omb964zT2pjE0RfXVA3XBI1wVe19C5lYsO
	 elMYjyrL1K/bo8yo0rFYHJhu1tADC5c53xXs75fiCuCeom6g8ZDylxrEufKiNDUXxGRNP
	 kqZ6rq18zM+hI1FmnPiyKFUq0xc5/sNeMC66cKwTQjv9dQJ+qfrbqOknvDx6h8pDLDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="K3wZpk3/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C51FB606A31C;
	Mon,  7 Dec 2026 21:21:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K3wZpk3/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5EE271F00936;
	Mon,  7 Dec 2026 21:21:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796678513;
	bh=/SLj9g9cT0AI5BwTOLJcOlDfKPzYKXnNaYo0IYjwCuc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=K3wZpk3/TAz/dAoqxuN3NnCCet5b+wzfUIcQVWKIGq8hQs4tJeCIbZokx8MeloFbB
	 OuR06UM11LNjHqA3Tz3LI4xqDTR4En89+8RyGGHHbeWktPBnndjEAhTSPHnRkw9r+Q
	 KY2x4RBOAOJt6GWB57Or87P+KVvJZnx6UsZYwEYC/BC0/WgZiPS1XUqLPDkw22sEEW
	 T6GHCrIlxTPrTco/XVBDzCdr/tITBZkg1Bu7MjKR/8C0nLkkfU8m1CSaNVjsBWfGyP
	 u2rAIy4OmnqA3HG+IipBREYmzkXMQnlV44nMxi9yGDVEw9MbGQ/KzyZVC1c1nM+H90
	 ItbMS/7lWcJRg==
Message-ID: <sashiko-outbox-255150@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/3] llist: add __llist_add_ordered()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yifan Feng" <evanfengff@gmail.com>
Cc: linux-trace-kernel@vger.kernel.org, linux-s390@vger.kernel.org, "Heiko
 Carstens" <hca@linux.ibm.com>, "Vasily Gorbik" <gor@linux.ibm.com>, "Alexander
 Gordeev" <agordeev@linux.ibm.com>, "Christian Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261207210534.47295-1-evanfengff@gmail.com>
References: <20261207195038.15302-1-evanfengff@gmail.com>
 <20261207210534.47295-1-evanfengff@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 21:21:53 +0000
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] llist: document concurrency contract and clarify
  __llist_add_ordered() name
- [Low] llist: __llist_add_ordered() returns void unlike other llist_add
  helpers
--

commit 73074b9d59bac7edec4f53f88250f083b1033c1e
Author: Yifan Feng <evanfengff@gmail.com>

llist: add __llist_add_ordered()

This commit adds __llist_add_ordered() to insert an entry into an llist
using WRITE_ONCE() and a compiler barrier() so that same-CPU interrupt
or NMI walkers do not see the new entry before its next pointer is set.

> diff --git a/include/linux/llist.h b/include/linux/llist.h
> index 413249764f7bc..129f38ee6acfa 100644
> --- a/include/linux/llist.h
> +++ b/include/linux/llist.h
> @@ -270,6 +270,14 @@ static inline bool __llist_add(struct llist_node *ne=
w, struct llist_head *head)
>  	return __llist_add_batch(new, new, head);
>  }
> =20
> +static inline void __llist_add_ordered(struct llist_node *new,
> +				       struct llist_head *head)

[Severity: Low]
Should __llist_add_ordered() return bool like the other llist insertion
helpers?

llist_add_batch(), __llist_add_batch(), llist_add(), and __llist_add()
all return whether the list was empty before adding the entry.  Saving
head->first in a local variable and returning !first would keep the API
consistent with no overhead when callers ignore the return value.

> +{
> +	WRITE_ONCE(new->next, head->first);
> +	barrier();
> +	WRITE_ONCE(head->first, new);
> +}

[Severity: Low]
Should __llist_add_ordered() document its concurrency contract and use a
more specific name?

Unlike the other __llist_*() helpers, this has no documented llist_*()
counterpart and supports live traversal, which directly contrasts with
the file header comment stating that entries cannot be traversed safely
before deletion.

Because it uses only WRITE_ONCE() and a compiler barrier() without an
SMP memory barrier or atomic head update, it is safe only for a single
writer with same-CPU IRQ or NMI readers using READ_ONCE(), not for
cross-CPU lockless readers on weakly ordered architectures.

The generic _ordered suffix does not distinguish local compiler ordering
from SMP ordering.  Adding a kernel-doc comment for these constraints
and using a name that reflects local compiler ordering would help
prevent future misuse.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207195038.1530=
2-1-evanfengff@gmail.com?part=3D1
