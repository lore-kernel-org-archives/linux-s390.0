Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796690857;
	b=5mpqBZ7i7nMZAL4mvqVEXze+Qqm24uXrhnNHCzGlJ+FwYk1sGHddpcw1KDiT118W+Y76
	 a/+ilUGESYUWeCSJdMEhLBhnc1J57ylNkrPEUWgV0GtzW+/B9VznBmEoPtO5oH0jCQEUv
	 aj8NkifQdOZ8rAZ/XPaZ0b0IYwBYZ4RpQ1ricvsQ+mvEsw+bU1E/yawHBIWJd4+j909T6
	 Teva0IrgPs+9hFMmv9ZblWvj6Mb3g8yTgViHqJ8sw1QGHsfDNwT9wP+tzk15m/9CEsAkY
	 IEF3XiGD/wg0YGnwGafgl2QchT/Rdg8U1sJ/mmdTrhl4Iuq9gfI0jmmawlx2W+MBtkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796690857;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=bu6/O0zN2K1VIrckH0ptjtwBpNkhR5Ry0syD/iLgQM0=;
	b=udO/6zWRwqO64p74d4pO6csp29U6U47q27ol/opHrzOb+3eEKD6EsvfB7LY9fCW404MT
	 f3toa2AyHYDW8ae6rlTrMKKAnFtSbVQBcfF442VQGwhJTbAHk32AGp2hM6kv9TTZTGLsW
	 M66bXno8z8ycC15w8fK/+/UKPwSXT+/LrIEjMaqCCzVQoOnjhitF/yFwIXyI5fecA6CSk
	 ODu8Exqooza60qMMghaPeGwLT4apeUZjEXILSQtH6fc9XKYqD0JcsywRB+BcUZ22zEKkG
	 VsqvlkX2/CLthx9id0gH8W4RDVTUrEWih0FCSs76N6TZj/J1lljMuh/rBTMgtYtVtCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SxbcENfV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACD58606A338;
	Tue,  8 Dec 2026 00:47:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SxbcENfV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7EE121F0092B;
	Tue,  8 Dec 2026 00:47:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796690857;
	bh=bu6/O0zN2K1VIrckH0ptjtwBpNkhR5Ry0syD/iLgQM0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SxbcENfVC8PxululJ3t9LIClyxkV3pa2IPU2CSCMNRgPAcsUEmtprEIGi4ssrSD6o
	 GLoXBhPvYm9ti8A78wNPT2qqXq604msjKG3xCwLywSquxP0+RUFsXjzgQ/l+9VF66V
	 vr32wlqmM3Xz0ZZKZOE3iV4NiJKL8OsJU5yMbDbbo0hCX02lKJ8c969xb2NucBNwbj
	 mYLY3gQnIX+75HweYvDFWF+xvJ3ZVPyEbHixfWqG9d0g4zjZbvSZbg6wnbilMF4gw2
	 WOF6DUx9SKNBMG0FylZOuUTDd0hfQLgrDiv29NMahF6XyuvP2+e6NzvlDlXOPUZkXz
	 EYRjU+yumMk4A==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: sashiko-bot@kernel.org
Cc: "Yifan Feng" <evanfengff@gmail.com>, linux-trace-kernel@vger.kernel.org, linux-s390@vger.kernel.org, "Heiko Carstens" <hca@linux.ibm.com>, "Vasily Gorbik" <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>, "Christian Borntraeger" <borntraeger@linux.ibm.com>
Subject: Re: [PATCH v2 1/3] llist: add __llist_add_ordered()
Date: Tue, 08 Dec 2026 09:47:33 +0900
Message-ID: <undine-1796690853643711296-54c01ffed1de4701@undined.local>
X-Mailer: UndineD 0.1
In-Reply-To: <sashiko-outbox-255150@kernel.org>
References: <20261207195038.15302-1-evanfengff@gmail.com> <20261207210534.47295-1-evanfengff@gmail.com> <sashiko-outbox-255150@kernel.org>
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit

On Mon, 07 Dec 2026 21:21:53 +0000, sashiko-bot@kernel.org <sashiko-bot@kernel.org> wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Low] llist: document concurrency contract and clarify
>   __llist_add_ordered() name
> - [Low] llist: __llist_add_ordered() returns void unlike other llist_add
>   helpers
> --
> 
> commit 73074b9d59bac7edec4f53f88250f083b1033c1e
> Author: Yifan Feng <evanfengff@gmail.com>
> 
> llist: add __llist_add_ordered()
> 
> This commit adds __llist_add_ordered() to insert an entry into an llist
> using WRITE_ONCE() and a compiler barrier() so that same-CPU interrupt
> or NMI walkers do not see the new entry before its next pointer is set.
> 
> > diff --git a/include/linux/llist.h b/include/linux/llist.h
> > index 413249764f7bc..129f38ee6acfa 100644
> > --- a/include/linux/llist.h
> > +++ b/include/linux/llist.h
> > @@ -270,6 +270,14 @@ static inline bool __llist_add(struct llist_node *new, struct llist_head *head)
> >  	return __llist_add_batch(new, new, head);
> >  }
> >  
> > +static inline void __llist_add_ordered(struct llist_node *new,
> > +				       struct llist_head *head)
> 
> [Severity: Low]
> Should __llist_add_ordered() return bool like the other llist insertion
> helpers?
> 
> llist_add_batch(), __llist_add_batch(), llist_add(), and __llist_add()
> all return whether the list was empty before adding the entry.  Saving
> head->first in a local variable and returning !first would keep the API
> consistent with no overhead when callers ignore the return value.

Yes. Anyway, since it is an inlined function so if the caller ignores
the return value, it should be optimized out.

> 
> > +{
> > +	WRITE_ONCE(new->next, head->first);
> > +	barrier();
> > +	WRITE_ONCE(head->first, new);
> > +}
> 
> [Severity: Low]
> Should __llist_add_ordered() document its concurrency contract and use a
> more specific name?

Yeah, this is important.

> 
> Unlike the other __llist_*() helpers, this has no documented llist_*()
> counterpart and supports live traversal, which directly contrasts with
> the file header comment stating that entries cannot be traversed safely
> before deletion.
> 
> Because it uses only WRITE_ONCE() and a compiler barrier() without an
> SMP memory barrier or atomic head update, it is safe only for a single
> writer with same-CPU IRQ or NMI readers using READ_ONCE(), not for
> cross-CPU lockless readers on weakly ordered architectures.

Especially, this is the core point. the same-CPU IRQ/NMI handler
must use READ_ONCE() to check it.

> 
> The generic _ordered suffix does not distinguish local compiler ordering
> from SMP ordering.  Adding a kernel-doc comment for these constraints
> and using a name that reflects local compiler ordering would help
> prevent future misuse.

This is also a good point. (and we don't need SMP ordering here)

Thank you,

-- 
Masami Hiramatsu (Google) <mhiramat@kernel.org>
