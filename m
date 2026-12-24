Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798086237;
	b=LO2N1EYxMbpNt+VMjIjQk6M4zD2iyn2I3BBUR1dTZa8pYCJEkvJJU25i6N5qTLTfJ0f1
	 dd2uGar8jZq/Kkqd3a+CxnRAHNTsiAn+n4y/AvJK7BL6qVLQjYbWNt4Thj8fKH0T/PNL4
	 fsFGN2sjRNlYwZBuLfA2LQZtoz4gwnF5CW3fICKXb4MhoRocmSY/ngsLU1N8cN4Fwm/yJ
	 qXd7vihfhr84zB7En2AxX2EBPwcJHCYz9U05J9LPUha5buNQTipCzOCw4r14eCNu/3Ddo
	 gOEJiQMfSXiAPbbqvit+X6S1H/TsaEBCq+Q0d+TsSCvPO82nXpXk34YyYD0Vw4FZIlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798086237;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=v1PvWCYvZdHXU55rDqkyfT8JgqdWeXW4fzxXu3KITQI=;
	b=T4y9ZWsibsOnnXjNmrdWD/cXA9ZGRErcVJs0e1NGj7IkcPbbHygtENu3BZVvChUwkfsM
	 hiUyKZZJWurbVGBI7OUpSeIEm9H5GmL5uwhR6ICanRTUcZsephe21swLDOBF6Dnk4HdPI
	 n4YqjnLOBZJGkW0j68DjDZ8VCenOOuAOo4UUsZfOpHMLUUEpduBK9y/GXe/9g6b+lp1I+
	 LpgFzeK1j3FHI7tpuoOcaAqxFuYw/Q85A7SJu49RYqVpSYwTT5B+tvRj/9RTKD0N1KX67
	 Iwfe4EWIOzWiiDlQ6J2tWftWujoA1HfQrgARltbYHFEPjWmTSbPwItxtjlymyFqqoEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HbKEClUF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D15B606A31A
	for <linux-s390@vger.kernel.org>; Thu, 24 Dec 2026 04:23:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HbKEClUF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5F77C1F000D9;
	Thu, 24 Dec 2026 04:23:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798086236;
	bh=v1PvWCYvZdHXU55rDqkyfT8JgqdWeXW4fzxXu3KITQI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HbKEClUFfjuaXZYZ+joKXlpeHcp780IT82mfaE2KHHmhf3U3Q+NdykcJYXJ3t9Bm6
	 t9v7vGSGMwZlfkKsijGlhvawvODDGWH85UWbwUJO1bLqI3k6p3geDYMXkCB/UHhzWS
	 Rzv5omX6UQO9lvjdspPgRcCCczU3snSLWcbStCcA1RsAyuNcfmkUw2FJeBDrGhbK+a
	 IFh1uxoAszN6EpsQi93l/K0sdMN6QrRkm/cXgRWXkZZrG9j43aO+fpeDXFfz3R5UDb
	 2X+1bsqMQihutwRj0zm1ow25t2ZvnZWGP/Jo4k30M5D3TWmXWMgAcGv6lGRHXe0gzC
	 N1TL1gAlilRUA==
Message-ID: <sashiko-outbox-286855@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] s390/cio: Fix device reference leak in chsc_async()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ma Ke" <make_ruc2021@163.com>
Cc: linux-s390@vger.kernel.org, "Heiko Carstens" <hca@linux.ibm.com>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>, "Christian
 Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261224041428.2821306-1-make_ruc2021@163.com>
References: <20261224041428.2821306-1-make_ruc2021@163.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 24 Dec 2026 04:23:55 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] s390/cio: UAF in chsc_async() from put_device() before loop
  continuation
--

commit af50578103305aeddc16eb6af1532f4574aba483
Author: Ma Ke <make_ruc2021@163.com>

s390/cio: Fix device reference leak in chsc_async()

This commit adds a put_device(&sch->dev) call in chsc_async() before
continuing to the next subchannel when private->request is already set.

> diff --git a/drivers/s390/cio/chsc_sch.c b/drivers/s390/cio/chsc_sch.c
> index 225aaac7dd309..4d3cdec8a7352 100644
> --- a/drivers/s390/cio/chsc_sch.c
> +++ b/drivers/s390/cio/chsc_sch.c
> @@ -215,6 +215,7 @@ static int chsc_async(struct chsc_async_area *chsc_ar=
ea,
>  		private =3D dev_get_drvdata(&sch->dev);
>  		if (private->request) {
>  			spin_unlock(&sch->lock);
> +			put_device(&sch->dev);
>  			ret =3D -EBUSY;
>  			continue;
>  		}

[Severity: Medium]
Can this put_device(&sch->dev) cause a use-after-free on the next loop
iteration?

Continuing the loop immediately passes sch to
chsc_get_next_subchannel(sch), which hands &sch->dev as the start cursor
to driver_find_device().

After spin_unlock(&sch->lock), a concurrent css_sch_device_unregister()
and completion of the in-flight request can drop the other references.
put_device(&sch->dev) then frees sch and sch->dev.p before
driver_find_device() dereferences start->p:

CPU0                              CPU1
chsc_async()
  spin_lock(&sch->lock)
  /* private->request !=3D NULL */
  spin_unlock(&sch->lock)
                                  css_sch_device_unregister()
                                    device_unregister(&sch->dev)
                                  /* in-flight request completes */
  put_device(&sch->dev)
    device_release()
      kfree(sch)
      kfree(p)
  chsc_get_next_subchannel(sch)
    driver_find_device(..., &sch->dev, ...)
      start->p->knode_driver      <-- use-after-free

driver_find_device() passes &start->p->knode_driver to
klist_iter_init_node(), causing a slab use-after-free read and a
possible atomic increment on freed memory via kref_get_unless_zero().

Keeping the reference on the previous subchannel across
chsc_get_next_subchannel() and dropping it only after
driver_find_device() returns would avoid this regression.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224041428.2821=
306-1-make_ruc2021@163.com?part=3D1
