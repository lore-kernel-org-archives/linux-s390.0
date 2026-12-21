Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797885563;
	b=rgb3iYh7hv02thO29vcrRQW9HIHdSVkO2IpopgQEXzotuGnMMcPNyZH2BjQMERfGcbHT
	 c/h2+pqOWqvrW9CQhu2nStOpJrxSPy4zSD1rx0PtcSf6w3FhK3FOkIGiDGXQlPRjGbOVr
	 Q5qkDHDDti921UA9id5LPF8dUoYxpvHK9WJ0hsxd2WRkNFMcsyASKjpsbWzasGf2/hcwt
	 g5En3m6AuwVFq4aDnZcWMgQVlbc6AubXO8yXhXlaG7gFbUxeS1sQHZg6r+6M6BBdtrhWN
	 IT4WXOsgN2RsvUFX+XsE4C+w4PkGb/4qgR4KlcbhZ18XbjZrcQ9HrDr4yyNpwCloqDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797885563;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=LJu11bZO+BEO9uH4qm0P+XO0b6xRtDlBcPsuq+Kk8AU=;
	b=sG78Wic2B9zpSmHUjUkIoBtG2vpiWXanmFmZqxEf2pH0iB4hT6DK0YaaOp17DUP4cY/F
	 7sHc4CLC3V4FCkm71rbzAD+Ewm7Aw9ZULcEME1GDJ+nBmDE7P46mtLY+pVX61CvDcUuMy
	 dI1RiLKRoomzIYCazryIwknrD4DlmcUiKs+5rjamq0oQzaJQ8QQzGob8g7M9tkhQNpLLZ
	 1nYVfpdg9tLzRqN6gb6ncfGQfxqrBZoSGEGrk1vDdoJ8jACDbqaonQK6ITNRubIb8pIIl
	 8OCBUCO921tCGFPY8C5GwD4oBBM42L+iVPsdEUvkjYjJv+ssopiOqjSEE312XLnOdew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MjcDFUhE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3F07606A681
	for <linux-s390@vger.kernel.org>; Mon, 21 Dec 2026 20:39:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MjcDFUhE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 324511F000DA;
	Mon, 21 Dec 2026 20:39:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797885563;
	bh=LJu11bZO+BEO9uH4qm0P+XO0b6xRtDlBcPsuq+Kk8AU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MjcDFUhE79El/mYcu54Lcb5SHSFOxeGTPMFmbjtkW6Ww10/bJD7iv1zSHnl7J+liW
	 VsVhZep8GiEEM+z9/Frrhq3y1Hd0LG2dSsfpetm6xSPxFtFQ8XABd1W4d4DNeLCBDR
	 EJ4foNjyVj17fvwDQHq29qX94zGmV3zyyq3dl0Mv6JFiFrggD/VEl2MvATku8VBDeF
	 qXSSXZbs2wpgCta95Rxq1IAji9yifgGq1o8vSMDsg2h5wTRIzVhME6LNihXv+7viwd
	 5ehIQTsqeY1uporWeXpqmrg2roN29qgDzs58ZnklwY5BlCXySYwSrZ0Dw5fZofPE+v
	 rnA0vuIT1crOg==
Message-ID: <sashiko-outbox-283279@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 2/7] s390/vfio-ap: Re-filter the shadow APCB when a
 guest is attached
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jason J. Herne" <jjherne@linux.ibm.com>, linux-s390@vger.kernel.org
Cc: "Heiko Carstens" <hca@linux.ibm.com>, "Vasily Gorbik" <gor@linux.ibm.com>, "Alexander
 Gordeev" <agordeev@linux.ibm.com>, "Christian Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261221195330.160808-3-jjherne@linux.ibm.com>
References: <20261221195330.160808-1-jjherne@linux.ibm.com>
 <20261221195330.160808-3-jjherne@linux.ibm.com>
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
Date: Mon, 21 Dec 2026 20:39:22 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] s390/vfio-ap: stale reset_status keeps recovered adapters
  filtered out
- [Low] s390/vfio-ap: shadow_apcb and guest_matrix stay stale after
  unset_kvm()
- [Low] s390/vfio-ap: second Fixes trailer cites 51dc562af09d instead of
  70aeefe574cb
--

commit b432a83865038a9affea7ffc4688a35a9ff435df
Author: Jason J. Herne <jjherne@linux.ibm.com>

> s390/vfio-ap: Re-filter the shadow APCB when a guest is attached
>
> vfio_ap_mdev_set_kvm() pushes matrix_mdev->shadow_apcb to the guest
> without recomputing it. The shadow APCB is only updated by
> vfio_ap_mdev_filter_matrix(), which runs when the configuration
> changes, not when a guest is attached. A queue whose reset was not
> confirmed during the previous guest's teardown (reset_status is not
> AP_RESPONSE_NORMAL) can therefore remain in shadow_apcb and be handed,
> unreset, to the next guest that opens the mdev, breaking guest-to-guest
> isolation.
>
> Re-run vfio_ap_mdev_filter_matrix() before updating the guest's APCB so
> a queue that is not passable is never made available to the new guest.
>
> Fixes: 48cae940c31d ("s390/vfio-ap: refresh guest's APCB by filtering AP =
resources assigned to mdev")
> Fixes: 51dc562af09d ("s390/vfio-ap: allow hot plug/unplug of AP devices w=
hen assigned/unassigned")
> Cc: stable@vger.kernel.org
> Signed-off-by: Jason J. Herne <jjherne@linux.ibm.com>
> Reviewed-by: Anthony Krowiak <akrowiak@linux.ibm.com>
> Reviewed-by: Christian Borntraeger <borntraeger@linux.ibm.com>
> Reviewed-by: Matthew Rosato <mjrosato@linux.ibm.com>

[Severity: Low]
Should the second Fixes tag be 70aeefe574cb ("s390/vfio-ap: reset queues
after adapter/domain unassignment")?

Commit 51dc562af09d ("s390/vfio-ap: allow hot plug/unplug of AP devices when
assigned/unassigned") only wrapped kvm_arch_crypto_set_masks() in
vfio_ap_mdev_update_guest_apcb(); it did not add queue reset-status
filtering to vfio_ap_mdev_filter_matrix().

> diff --git a/drivers/s390/crypto/vfio_ap_ops.c b/drivers/s390/crypto/vfio=
_ap_ops.c
> index 10430b9446dbb..dfb3928d4dc2b 100644
> --- a/drivers/s390/crypto/vfio_ap_ops.c
> +++ b/drivers/s390/crypto/vfio_ap_ops.c

[ ... ]

> @@ -1850,6 +1851,13 @@ static int vfio_ap_mdev_set_kvm(struct ap_matrix_m=
dev *matrix_mdev,
>  		kvm->arch.crypto.pqap_hook =3D &matrix_mdev->pqap_hook;
> =20
>  		matrix_mdev->kvm =3D kvm;
> +		/*
> +		 * The queue state may have changed since shadow_apcb was last
> +		 * computed (e.g., a reset that was not confirmed when the
> +		 * previous guest was torn down). Re-filter so a queue that is
> +		 * not passable is never handed to this guest.
> +		 */
> +		vfio_ap_mdev_filter_matrix(matrix_mdev, apm_filtered);
>  		vfio_ap_mdev_update_guest_apcb(matrix_mdev);
>  		release_update_locks_for_kvm(kvm);
>  	}

[Severity: Medium]
Can this leave a recovered adapter filtered out of the next guest's APCB?

If an adapter is deconfigured or checkstopped during
vfio_ap_mdev_unset_kvm(), q->reset_status records the error.  When the
adapter later comes back online, ap_scan_domains() updates it in place
without notifying vfio_ap, leaving q->reset_status stale.

Because _queue_passable() requires AP_RESPONSE_NORMAL,
vfio_ap_mdev_filter_matrix() drops the recovered adapter here.  A later
VFIO_DEVICE_RESET ioctl clears q->reset_status, but does not re-filter
shadow_apcb or update the guest APCB, so the adapter stays hidden.

Retrying the reset on non-passable queues before filtering here would allow
recovered adapters to be passed through.

[Severity: Low]
Should vfio_ap_mdev_unset_kvm() also re-filter shadow_apcb after
vfio_ap_mdev_reset_queues()?

When a queue reset fails during teardown, delaying the re-filter until
vfio_ap_mdev_set_kvm() leaves the unreset adapter in shadow_apcb while the
mdev is detached.  Reading the guest_matrix sysfs attribute in that window
then reports adapters that will not be passed through when a guest attaches.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221195330.1608=
08-1-jjherne@linux.ibm.com?part=3D2
