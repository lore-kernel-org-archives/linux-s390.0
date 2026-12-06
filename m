Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796583057;
	b=ABg4T/VSjzRPYrc6qmlZau2SmGLK71j6qr02GPBuWsTmmxuMRo3efkjferqXyh06RwPf
	 jnZgST0Bo65etSFxFeq3M3rgYYvSH85jrn8yy3Dtx+IeVzGC+gSgY1txS1qwxrzf8Fe4a
	 UphVWF2yxpCZywEDy5jOBsDlqVjLdq8b5GnC7b7M6bac9xmPdV+SSVvcb5aAf6/rRF901
	 u8kPuqDpIVbrz623u63xa/RqN0mZNL816RJ16Jc0CFhQP5+eQSYDqqBaTN0OlKGCJDFJa
	 KEN2RJJTDPH7o3kZNSmYIWn8L4t1mIfZgsfk4SY1lAif1I/ST6Yxim+T0aWkGhNgP9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796583057;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=rLxG4Rz9zuTDowIcyQAiBRK2DtX2aphbfwjiyu6d5VI=;
	b=5sRkeUWdk58C/WW6YI1kNoXj0Ppp8r0k4Bi8Tb2WhhOvf9uF+sVV9REuD+aB2KP0iZHU
	 /oYKIAltg+rZFVQr1CtNKTQnuCMRtuqwI/iU8DQXwNDxA+0+fkGeLHHq9HNrwIt/LlXCo
	 dkrChbTgaMatkUf2LHf5G0kfoP9HtlqoIBbkm1iZbcUUxrOAsbsQucm22miNFRhYm8HVY
	 SyqeOVAICPEIVwQmKJkNC1lW8JkFcFAyFO3t9q42fgrH0GphtOpZ+/CqKQk72pdVN4/R5
	 k2FlRQc0CXlTTUn0Y/z1tl6QvlPlZ7rBDWIK7nuAq1OUct6brR5BKJPPYtaAZHFknLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WvVBlaUm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B421606A322
	for <linux-s390@vger.kernel.org>; Sun,  6 Dec 2026 18:50:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WvVBlaUm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 750A41F0092B;
	Sun,  6 Dec 2026 18:50:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796583056;
	bh=rLxG4Rz9zuTDowIcyQAiBRK2DtX2aphbfwjiyu6d5VI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WvVBlaUmsejvkSIYjeTA1A89kvWflYx3aiARMxLXrpp7ivbWoDXpCb8v8641fhY0W
	 jpebEXKFjI78nqjJH6w79ENBjqYWsX0o9emsYwpN6ygLMUJ5DAlHzwcIsZsBjnNHyQ
	 PUu3h+gRKV0ufrgeqUl/Cee/JzZwEyYDqqQzm5bh6DxynUiQ6MQFVQiITmOQt2tYYP
	 8BUHDUJSzOmm9kvF4819mDXRVl+2/HPl7QAS6XLm8SXSHDdn7Lowyz5LXNcCyfwmRE
	 GS6mlqYhScPQhoLgB7l+upEumTIdzAWCtaLaMBge1Eh0+aRtrTkuIIcwISdP4aUpnv
	 M2VVjPaLdQd3Q==
Message-ID: <sashiko-outbox-252728@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 02/20] s390/vmem: Check return value of
 split_pud_page() in modify_pud_table()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Heiko Carstens" <hca@linux.ibm.com>
Cc: linux-s390@vger.kernel.org, "Vasily Gorbik" <gor@linux.ibm.com>, "Alexander
 Gordeev" <agordeev@linux.ibm.com>, "Christian Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261206182850.1758673-3-hca@linux.ibm.com>
References: <20261206182850.1758673-1-hca@linux.ibm.com>
 <20261206182850.1758673-3-hca@linux.ibm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 18:50:56 +0000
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
- [Medium] s390/vmem: modify_pud_table() returns 0 on split_pud_page()
  failure
- [Medium] s390/vmem: modify_pud_table() stale ret and ignored
  split_pud_page() errors
--

commit f8a194e3e6ec3dcf106c7223f25784dcd40207f8
Author: Heiko Carstens <hca@linux.ibm.com>

s390/vmem: Check return value of split_pud_page() in modify_pud_table()

This commit checks the return value of split_pud_page() in
modify_pud_table() and jumps to out when splitting a 2GB PUD leaf fails.

> diff --git a/arch/s390/mm/vmem.c b/arch/s390/mm/vmem.c
> index 317bd01dca869..53c0cabfba436 100644
> --- a/arch/s390/mm/vmem.c
> +++ b/arch/s390/mm/vmem.c
> @@ -337,7 +337,8 @@ static int modify_pud_table(p4d_t *p4d, unsigned long=
 addr, unsigned long end,
>  					pages++;
>  					continue;
>  				} else {
> -					split_pud_page(pud, addr & PUD_MASK);
> +					if (split_pud_page(pud, addr & PUD_MASK))
> +						goto out;
>  				}
>  			}
>  		} else if (pud_none(entry)) {

[Severity: Medium]
Can modify_pud_table() still return 0 when split_pud_page() fails?

ret is initialized to -ENOMEM once before the loop, and any earlier
iteration that succeeds in modify_pmd_table() overwrites ret with 0.  If
split_pud_page() fails on a later PUD iteration, goto out returns 0, so
modify_p4d_table() does not abort and leaves the failed PUD unremoved.

Assigning ret =3D split_pud_page(pud, addr & PUD_MASK) before checking it
fixes this.

[Severity: Medium]
Even if modify_pud_table() returns -ENOMEM, do the callers of
remove_pagetable() silently drop it?

vmemmap_free() and vmem_remove_range() both ignore the return value of
remove_pagetable().  In sclp_config_mem_store(), vmemmap_free() drops a
split_pud_page() failure and clears sclp_mem->early_shadow_mapped anyway,
leaking the early KASAN shadow.

If the shadow range crosses a 2GB PUD boundary and split_pud_page() fails
on the second PUD after the first is unmapped, re-onlining the block
causes kasan_mem_notifier() to see !shadow_mapped(shadow_start) and call
__vmalloc_node_range().

vmap_pages_pmd_range() -> pmd_alloc_track() then walks into the intact
2GB leaf PUD, treating the KASAN shadow data frame as a segment table
pointer and corrupting kernel memory or crashing.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206182850.1758=
673-1-hca@linux.ibm.com?part=3D2
