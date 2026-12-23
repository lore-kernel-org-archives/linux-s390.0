Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798050495;
	b=pW3oswlcn+IVRlSDlxnU3yLM655EY6q+au5GSrmK/E4nLH118RrewrXG6Rc4/rynXNYf
	 +wDCLJ5QFMbroJVexLNU6AwE5/DwKBwE+seCVvZoHQFfqBAHBo40zoI2UB4Hq8RV/p2lN
	 DCLX81bhEg5ZVjFrU5h0OOt6TENf/QBPQ6ZK4cuKF/n68iRdkW9lfTkgPe9jA53VHxvQa
	 pAQ+MykDz8+wE/IibhEP6+blSrKzf2/5yo+0+otTqUZtQSznXvgBsuqbmfFcBd9AuQx5p
	 c6LBODZy+810X8x37n0jU5Jv+BuGmY0x4+NCPlHFEXUIyJ/R3xtlX0zWHh04S/qBJlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798050495;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=V+F+pdaqX7GvOHJ3oS0urUv/Z+jQqQRRzn4Xil+SEeE=;
	b=kJPv+mLZcxNAYZVC/7vrZK2/ltsyxOiKG0D7hDZEcFD06XV1CpIiRIS76XIiRyJ1ry5/
	 97j0bP8r9aIRIGpyiVswL9LiBRAuggwNkVvXrXVZiryeqdfSolLzU9K/GzuIbVNq18Ygy
	 7rY8I6mXCDlVSPXycJ/o32Sl+0407cv0ZxBxE4fxPv3uX9b4FZ+HbUAuK/1fRzO0toLvS
	 EhCyRcoxOL1A1rNcfFD3D2d2fWXPEN+yw7daBDuLqcU+kgLf6IEAMYbN2unFQrh1urvAQ
	 EzrgMgUPE8wINvAIhHhiyhNVnffbXeATibirDBV5ccoi6gFMSizoaTUc7Py+Tip1g3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F5cddhLq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DD2F606A31A
	for <linux-s390@vger.kernel.org>; Wed, 23 Dec 2026 18:28:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F5cddhLq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BD0261F000D9;
	Wed, 23 Dec 2026 18:28:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798050495;
	bh=V+F+pdaqX7GvOHJ3oS0urUv/Z+jQqQRRzn4Xil+SEeE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=F5cddhLqAUPmJz7OesbS9uZuiUb4R0YeKgnuCSfk/tG+0yAd2+4xRc1hNja0mAR2e
	 dCgIr0TYiAvgkGewL18MjI2gNiHzX2AZh0F5K+Z7T/5+ZzbRsB2Z3JBOzWuttZSpUO
	 G5Jts7F/cYQL5AolM43DFflY/bcPSroXrqtJQkr4XSRUrYyhfP9tANEAawQptYxfmK
	 lJ67UEOFhVP4fHTPoUpIoS3MHqpqPezurfWusTPnNUtGBAZ0Ci7e0KJL/oW003kikK
	 Ahxso3KLhXVeiqvbaW2TN+DlkhE1m3FClht/EhOO3e/CR5OJ2GoC29Cp5a3ZD/hzX8
	 uYiI4UyYtnfkQ==
Message-ID: <sashiko-outbox-286535@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/4] s390/pci: Use READ_ONCE/WRITE_ONCE for function
 handle accesses
Reply-To: sashiko-reviews@lists.linux.dev
To: "Farhan Ali" <alifm@linux.ibm.com>, linux-s390@vger.kernel.org
Cc: "Heiko Carstens" <hca@linux.ibm.com>, "Vasily Gorbik" <gor@linux.ibm.com>, "Alexander
 Gordeev" <agordeev@linux.ibm.com>, "Christian Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261223181520.839-4-alifm@linux.ibm.com>
References: <20261223181520.839-1-alifm@linux.ibm.com>
 <20261223181520.839-4-alifm@linux.ibm.com>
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
Date: Wed, 23 Dec 2026 18:28:14 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] s390/pci: zpci_create_device() locks uninitialized fmb_lock
  mutex
- [Low] s390/pci: commit message state_lock claim contradicts unlocked
  writers
--

commit 43c84c03b6e25d6e34e65457bd1b3a535f394a1f
Author: Farhan Ali <alifm@linux.ibm.com>

s390/pci: Use READ_ONCE/WRITE_ONCE for function handle accesses

This commit renames zpci_dev.fh to _fh, adds a zdev_fh() helper using
READ_ONCE(), and converts function handle readers and zpci_update_fh()
to use READ_ONCE()/WRITE_ONCE().

> The function handle is updated by zpci_update_fh() under state_lock, but
> many readers (config space, MSI, IOMMU flush, FMB, sysfs) run without it.

[Severity: Low]
Is the claim that zpci_update_fh() runs under state_lock accurate?

Several runtime callers reach zpci_update_fh() without zdev->state_lock,
including kvm_s390_pci_register_kvm() and zpci_event_avail_new_device().
zpci_create_device() in this patch also calls zpci_update_fh() before
state_lock is initialized.

[ ... ]

> diff --git a/arch/s390/pci/pci.c b/arch/s390/pci/pci.c
> index 06241fd9a475a..c87afe29a94f2 100644
> --- a/arch/s390/pci/pci.c
> +++ b/arch/s390/pci/pci.c

[ ... ]

> @@ -888,7 +888,7 @@ struct zpci_dev *zpci_create_device(u32 fid, u32 fh, =
enum zpci_state state)
> =20
>  	/* FID and Function Handle are the static/dynamic identifiers */
>  	zdev->fid =3D fid;
> -	zdev->fh =3D fh;
> +	zpci_update_fh(zdev, fh);
> =20
>  	/* Query function properties and update zdev */
>  	rc =3D clp_query_pci_fn(zdev);

[Severity: High]
Does this zpci_update_fh() call lock zdev->fmb_lock before it is
initialized?

zpci_create_device() allocates a zeroed zpci_dev and does not call
mutex_init(&zdev->fmb_lock) until after clp_query_pci_fn().

When __clp_add() passes a non-zero disabled handle (bit 31 clear) during
boot discovery, zpci_update_fh() takes the !zdev_enabled(zdev) branch and
locks the uninitialized fmb_lock.  This triggers mutex debugging and
lockdep warnings and can crash on PREEMPT_RT kernels.

zpci_update_fh() also checks zpci_use_mio(zdev) before clp_query_pci_fn()
has populated zdev->mio_capable.  Assigning zdev->_fh =3D fh directly here,
or initializing the mutexes beforehand, would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223181520.839-=
1-alifm@linux.ibm.com?part=3D3
