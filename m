Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797884583;
	b=GkXdCVYljSawldULgQcuXPnbEoe4+bu8pk0P4fxs0dg2rJLdxFRTaHfXI6nQ7rN1ib39
	 0ycUhp0dcYoQFVzZ1SPeyginqJ/UbTzFyM6/IRFkAUQC0rTYGbfdXuBAz9g4DSsme3r9n
	 SZz9fFFJ502HoD97JhorRnoikajprtNHKNrHmzvo1QsV0b3SL2Zk+e88yF3PmBSoE+gtD
	 lAlPgCMkMsQbjvh+NSlOP5icEE5qP8TivsNBTiWB7rvqVAS3xwI/AsWkkd+kYTECqTVxH
	 MN8vQ3cdsPz+BaiFP4xE2hIcOp4X04unS5HA8B5bN227IyA4Gc4y7z5zJCPS9M8XyNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797884583;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=bG6XTFbiiCOfF85rEIHmjcLGZ5ukJ19wnOi/lAnVur8=;
	b=TY2Q0f7CQTvRkJVXxkJGX7GuQMwkLfufU1pDRO6XosKc0NWF8Szpuj4AEDSh1WivYMS9
	 SncPOMeS9GTyq1+RSmkVwyxrgu53T9W+fz4ALHx454iWe9RUjSlGn2bDMacSsnR1AK64c
	 Qi8hikG1CkLUYRTJf2A39onc/pNxHHdNuOo1xn/lGaVA83D9+D2d7ioS8limAqnbkFSId
	 uaTecWr7u0A8xadDZ8vaMSsIpAs2cwN1iabGCQ1Zg4u/7ZEXQCkwxkG1EiIKd6glm5BKu
	 jFL69J93aRe8WGJhIHLw0ChaOy07H9CmiLJpvq98Rs1VthIeaG9+2dSVw0xLR8knxig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JMI7phjE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EDDE606A31A
	for <linux-s390@vger.kernel.org>; Mon, 21 Dec 2026 20:23:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JMI7phjE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B17E01F000D9;
	Mon, 21 Dec 2026 20:23:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797884583;
	bh=bG6XTFbiiCOfF85rEIHmjcLGZ5ukJ19wnOi/lAnVur8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JMI7phjEzJ3zciKdkhOfQy4hnbl2G5lKfOBKowaJlWQn3a/s+Dn+cW5u5qSf+5e2K
	 jH0+IHXTp+Tx3ixvVHNtsEcOKgvs+SWXfqdsPojN9jbajXDQMht/5hnOycLSAhxr3q
	 08ARr+eE74nIrI3VvyKS10NkeXapDDdhNsTPWS7NugbR0Q+QdGKwgTQOqWDK6Ko5+m
	 5ssr35ejpzzvl/0rJnUTUt8JHmtFriy+SHO6SjVXw3BoYJzQY5T1RMsxmhbODOxppa
	 rmanGAFLcncHl/PYmYE575JrbDf2TZb6ldBvjTT7zLRcIZ66UwzmufFoaPzsMyl5Vv
	 HGH3XDqGNM7cQ==
Message-ID: <sashiko-outbox-283237@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1 2/4] s390/pci: Set PCI device state to normal on hot
 reset
Reply-To: sashiko-reviews@lists.linux.dev
To: "Farhan Ali" <alifm@linux.ibm.com>, linux-s390@vger.kernel.org
Cc: "Heiko Carstens" <hca@linux.ibm.com>, "Vasily Gorbik" <gor@linux.ibm.com>, "Alexander
 Gordeev" <agordeev@linux.ibm.com>, "Christian Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261221175948.925-3-alifm@linux.ibm.com>
References: <20261221175948.925-1-alifm@linux.ibm.com>
 <20261221175948.925-3-alifm@linux.ibm.com>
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
Date: Mon, 21 Dec 2026 20:23:02 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] s390/pci: zpci_hot_reset_device() clears
  pci_channel_io_perm_failure state
--

commit e24133d8212d541ccd71f5dc3f151691b4ac6407
Author: Farhan Ali <alifm@linux.ibm.com>

s390/pci: Set PCI device state to normal on hot reset

This commit moves the reset of pdev->error_state to pci_channel_io_normal
from zpci_event_do_reset() into zpci_hot_reset_device() so all hot reset
callers leave the device in the normal state.

> diff --git a/arch/s390/pci/pci.c b/arch/s390/pci/pci.c
> index eef10dd1beed8..283eac13740b5 100644
> --- a/arch/s390/pci/pci.c
> +++ b/arch/s390/pci/pci.c

[ ... ]

> @@ -804,6 +805,12 @@ int zpci_hot_reset_device(struct zpci_dev *zdev)
>  	}
> =20
>  	rc =3D zpci_reenable_device(zdev);
> +	if (!rc) {
> +		pdev =3D pci_get_slot(zdev->zbus->bus, zdev->devfn);
> +		if (pdev)
> +			pdev->error_state =3D pci_channel_io_normal;
> +		pci_dev_put(pdev);
> +	}

[Severity: Medium]
Can this overwrite pci_channel_io_perm_failure on pdev->error_state?

Unlike zpci_event_do_reset(), zpci_hot_reset_device() is also called from
reset_slot() via pci_reset_function() or vfio_pci_ioctl_reset() without
checking pdev->error_state.  In pci_dev_set_io_state(), permanent failure
is terminal and only pci_channel_io_frozen may return to normal.

On a permanently failed device, pci_dev_save_and_disable() skips
pci_save_state() while pci_dev_is_disconnected() is true.  Clearing
error_state here causes pci_restore_state() to write unsaved config space
to the device and revives it for future error recovery.

Using cmpxchg(&pdev->error_state, pci_channel_io_frozen,
pci_channel_io_normal) would preserve pci_channel_io_perm_failure.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221175948.925-=
1-alifm@linux.ibm.com?part=3D2
