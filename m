Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797885633;
	b=hdHZhbliQPHOMgbQsQ5ZhHX+xEB6SstP2vi0cVzIqO8Rv3NU29paKhXb7+aU6Ggl2NZ/
	 z4tEJ/R3Soqzf/jOVnwWhffZe12RrAb+JKDFsGhC/6XKfF0usx6rwNJOWrSdSlfQH/tyB
	 HRqfDYCkCNz/+4hhEU7+NIVr4mFzHLc8m3SCBIrZZFn05B+d60psZ0q1PnLqahRvZqGWN
	 eBX9j2WZwuzzkhwKnHPDdGJu2pje9S+reTlje4FGfhx3TwWWfnJLy1vxIDJpr0V3hVgXL
	 mWKJk+H5uSS39BFikG/hRzJ2dmfyjknUzLxyq7VbOJGfmT8Zunx8tso3hMH7c7QVFuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797885633;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=SQDdkbFi1aaGnwMUpAM8ANDOrmLHb9fXepl2jgIK8uQ=;
	b=a4rfdkdHvgDkfPCSIEm7j9wi0MLj9LYojkGCD+eEV+8MWZA0KbPkPyYoT3YzODb1gL/q
	 k89hzrFMLPJCn/HwqBS2L3amjDIlEEORTnvzXzbLRuuMPiYU85QoY4mTe5Nu6OG4xUVeA
	 TnmVpHPmfDpnBR6sWgAWlM6gIGli8DgAoFgpm33YlyTze+WtlIrLvTNdkKFHQLXmYtZgg
	 QUAvilf5lRXvzFktD8XsHrE5Hw9GozcnQqBd10WuX4C/kQC8lCpg62rfmBPEP6MfUGKGL
	 MsNv8zW153Dvprb2U22x2yVbxC+a7oI6ZQYqYFmPUpbbthoDN2ApR4BhOrJ6/R7pG9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=maODBJHx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5C0F606A339
	for <linux-s390@vger.kernel.org>; Mon, 21 Dec 2026 20:40:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=maODBJHx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 46F8D1F000DB;
	Mon, 21 Dec 2026 20:40:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797885632;
	bh=SQDdkbFi1aaGnwMUpAM8ANDOrmLHb9fXepl2jgIK8uQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=maODBJHxW13YWYQDfxMf5iIlu6saQw9Cnp3MgYafvUezON28snva4Y1U1dpX7z8F4
	 qdJlPzY6Qt7UDtiny6+z/zO0kx74o6nyEgL0nmJtMBP1IMkMWxJLqhJ1d5YFa7dfxl
	 5w453X1H2ds2BAQVgdV4cngNKYNG02qKncrWPFox2CRPiplkUeVHJhAPFioWUN1npg
	 15BqkmFRADr0ErGmyAPqOslDQVjeiHGH9r62G8xxbg6jpdQ16KOC24QXZafiakrlBm
	 kSc75m7qa/tvAo0eIqA/RWH1jjZ7oVppO1PBzzN4UhfJ6dI1nyvi1iclRsKgjxiK5A
	 6Rbu/RAyuQzfg==
Message-ID: <sashiko-outbox-283281@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1 4/4] s390/pci: Report zPCI status without holding
 device and state locks
Reply-To: sashiko-reviews@lists.linux.dev
To: "Farhan Ali" <alifm@linux.ibm.com>, linux-s390@vger.kernel.org
Cc: "Heiko Carstens" <hca@linux.ibm.com>, "Vasily Gorbik" <gor@linux.ibm.com>, "Alexander
 Gordeev" <agordeev@linux.ibm.com>, "Christian Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261221175948.925-5-alifm@linux.ibm.com>
References: <20261221175948.925-1-alifm@linux.ibm.com>
 <20261221175948.925-5-alifm@linux.ibm.com>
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
Date: Mon, 21 Dec 2026 20:40:31 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] s390/pci: misplaced zdev_fh() update in zpci_report_status()
  breaks bisect
--

commit 45e358631752cd65a32c9f217563591d859b77ed
Author: Farhan Ali <alifm@linux.ibm.com>

s390/pci: Report zPCI status without holding device and state locks

This commit separates formatting the zPCI status report from sending it
via SCLP so that the report can be transmitted after releasing the PCI
device lock and zdev state_lock.

> diff --git a/arch/s390/pci/pci_report.c b/arch/s390/pci/pci_report.c
> index 72ecabf7003c4..761a2b80ce507 100644
> --- a/arch/s390/pci/pci_report.c
> +++ b/arch/s390/pci/pci_report.c

[ ... ]

> @@ -153,7 +163,7 @@ int zpci_report_status(struct zpci_dev *zdev, struct =
pci_dev *pdev,
>  	report->data.timestamp =3D ktime_get_clocktai_seconds();
>  	report->data.err_log_id =3D ZPCI_ERR_LOG_ID_KERNEL_REPORT;
> =20
> -	ret =3D sclp_pci_report(&report->header, zdev->fh, zdev->fid);
> +	ret =3D sclp_pci_report(&report->header, zdev_fh(zdev), zdev->fid);

[Severity: Medium]
Should this conversion from zdev->fh to zdev_fh(zdev) be folded into
commit "s390/pci: Use READ_ONCE/WRITE_ONCE for function handle accesses"?

That earlier patch renames struct zpci_dev's fh field to _fh without
updating zpci_report_status(), so building s390 with CONFIG_PCI enabled
fails to compile at that commit and breaks git bisect across the series.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221175948.925-=
1-alifm@linux.ibm.com?part=3D4
