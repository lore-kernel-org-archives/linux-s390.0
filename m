Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796376067;
	b=lYKcsVQd0YSusJRnDFwCJy9lEV6GAR4ZYMGT1Gzw81T4Ml1UgCnXoUT2l+Vba4+AEueK
	 tNgwiDidsrt5GXDDg0NVZ/BSSRcZ9kGWI4u603CM5vVdEK1dYYKVmIWpfayV+bxAFWIZb
	 gopfaBQg6uKMaIettXu1/Y0FCsTyaIns+giNl1eyWmxilGqNJU7RPEBkvwcylp+rv96Wd
	 ZM1GGfmKfXMi/PKgyZ2UvjFCsi7wijndSLYnKL/vTow/lovzTMDaGNwhwyEdY4mFaWZ1N
	 KX16Z8LyT3gvfUKn3N+WtX/Gybao4XO71H8U6ctWMrTh79bEYnzHG/nOn8i567bqekA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796376067;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=w36jDKw2tyPSmlaKG6GCIPKEV2Yr04D1asS9kwk9hf0=;
	b=EcvHS6lREtVc+LueiYVXNLFAqA8OP4FkGm9QktPQ4Zdj1VL9bYkQz6XkECx43mQYKTk5
	 AFabvhhK/byeWN8YaCAnE+2yyDgsY9p+fg/zLHgSokdpqTsmpNI4ATdLgHp/sDkwaa4aD
	 iA6tPOFmCbuE6lx/Me+VCTIQJ8dUBt5C8CgyiIoW2Y1tVqaJf28mRqh/arFnxPyQhPenX
	 Fo9WPhZv9Q8+W/agJeTXO186EVManLOKFp6OaGdxI3k+bCHVBeXte4PDNfCtbZCQx6W1m
	 yX2eDz5PgreKFhb2se8rwU9XGLJZGTwuJxjvJ1XQxxHNWo9raorf1Qc3N+C4dubWXlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VlkAeBmW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99D67606A32C;
	Fri,  4 Dec 2026 09:21:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VlkAeBmW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4724E1F000CE;
	Fri,  4 Dec 2026 09:21:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796376067;
	bh=w36jDKw2tyPSmlaKG6GCIPKEV2Yr04D1asS9kwk9hf0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VlkAeBmWew4gDN3gHwmRGuUFpsW4A6HDMwdhu3y+9aN6kVDQsCOKmLCqJvABalW5U
	 BVZRJ163LCk2UcSpfNrOW50dKsySZtl/819ciFMZvuDNeV/TBAuLcbwgVNwpuntKbd
	 PRKq5F3UVx2ZiG20RpgiEeIrmS16OSdu1fEV6N3EOFxKYmVRp234lfri6+uTo15N5S
	 FdJXbJsx18IWrYi9FELQCFfLjM9OM8e8tYYCx2aE43mqxjFHM089Jc9ryXyRIX/rrf
	 WKX7xY/JnWkEOy6ZYS5C/uVn88j2kiy7ZcpWUpYl73NC9qP10mciI/QB1FH99p6s+L
	 ek2Uw6kouRFzA==
Message-ID: <sashiko-outbox-249492@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] KVM: s390: Use a unique s390dbf name per VM
Reply-To: sashiko-reviews@lists.linux.dev
To: "Christian Borntraeger" <borntraeger@linux.ibm.com>
Cc: KVM <kvm@vger.kernel.org>, linux-s390 <linux-s390@vger.kernel.org>, "Heiko
 Carstens" <hca@linux.ibm.com>, "Vasily Gorbik" <gor@linux.ibm.com>, "Alexander
 Gordeev" <agordeev@linux.ibm.com>
In-Reply-To: <20261204091131.150681-2-borntraeger@linux.ibm.com>
References: <20261204091131.150681-1-borntraeger@linux.ibm.com>
 <20261204091131.150681-2-borntraeger@linux.ibm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 09:21:06 +0000
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] KVM: s390: missing Fixes trailer for s390dbf name collision fix
--

commit 44f60dc949bf9736d39d3d369619a275bbd044f6
Author: Christian Borntraeger <borntraeger@linux.ibm.com>

> KVM: s390: Use a unique s390dbf name per VM
>
> The per-VM s390dbf area is named "kvm-<pid>". When one process creates
> more than one VM, the second debug_register() will fail with
>
>   debugfs: 'kvm-<pid>' already exists in 's390dbf'
>
> The VM is still created, but no debugging can be done.
>
> Append a sequence number that goes up by one for each VM created, so
> every VM gets its own directory: "kvm-<pid>-<n>".
>
> Signed-off-by: Christian Borntraeger <borntraeger@linux.ibm.com>

[Severity: Low]
This fixes the s390dbf directory name collision when a process creates more
than one VM.  Should this include a Fixes tag for the commit that introduced
the PID-only naming?

  Fixes: b0c632db637d ("KVM: s390: arch backend for the kvm kernel module")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204091131.1506=
81-1-borntraeger@linux.ibm.com?part=3D1
