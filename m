Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797885265;
	b=Yz3ABAi+xaTChNg4agXv9dU7fo4KTZg8fOeWpDZpRVMwfpfy60LjME2nN97dlMuUSX3C
	 WRRYrDPNzVB65wBuOxxOjAWcSQ1ddebBv/WKeRbIDSkBbaQmlcyNKRuWreU9XT4bpHygv
	 KKJZyn1zBig/HtAVS/YsbI8Z4B/s7i9mck5tSp9sIyzu1yGaKpDm/tDfyxO/rlGkY13/l
	 hxWoHzVCi+mM1BfFiRaoF1lNXUmw4H4U/dVlwwjA7T3p9gT0BcHmzuiAOO+4ccR5O+lE8
	 xcomocLuD8Xdx516GTUytN5gC/G+IyBvtMApSWd7wqYJglAyh1B544LgxOG3tNNNqng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797885265;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=EWRxXrlV404XOAbzxuIini6PZd9uAUInWB0Ul9Wj0ag=;
	b=Z3Ky0RqwA4ao0q5EjvEL8SHcYUw3SK9bOR/bP899iR5Eea2p586muHHzwSVV21ZnRFcK
	 8+EW3P1/BJFl84lQS5BY8tLBV9LHB8+eKbuhMwDBCyy8G5X2KH66qPotxNm79yVswuwHj
	 0Qmx0oksPcJ1gw2vCyA+emeou18PiHnF7AVmDYaQr/i3NHpF+RXKr7dECXtAealz09xrJ
	 rKy8YqKX3b0QPrRydcOuHmVhJiawTZv2nGh/EsM8DKAObrq5WZeiyybVONHGPyN9JXFDi
	 nSjrn98upqL34Mtu0Qn5+1sBQFFrHi3iTPqLsAMb5pFYYfG0GCwL51M4mGyPx9GQe1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=njG0AR34;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F13D2606A31A
	for <linux-s390@vger.kernel.org>; Mon, 21 Dec 2026 20:34:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=njG0AR34
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 425611F000D9;
	Mon, 21 Dec 2026 20:34:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797885264;
	bh=EWRxXrlV404XOAbzxuIini6PZd9uAUInWB0Ul9Wj0ag=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=njG0AR34RV47Ra6EigU4aR8qZX9O2mmVZcosIm1LXpE97M7SgxEgX7CkbZiQCSBSr
	 1wX9lbH0yRk2w9SVN6G7FIa5fVc1zVjY5IFsSiUXQZQZ/C69gbN3m4Fgb6HUPXr3XC
	 WoN6+92f8366+/W65Ms3MDBQsxknAkwUzKP57/2rawFYGM6lJvG0sMVbG0zb16S+jp
	 RGc6RBLKuMAAhecO+Buqf56tWXq3YwQ9u3y2N5bLfmXUYmUYUGjZg8aUMh8YBCz6m0
	 f6AcuRTzBy4gh2/wqTjQP4bzEgsefL77WbOJ91pmUu9mN10jtxSYJON9LIDX39XyjR
	 7vWhouYO3uVVg==
Message-ID: <sashiko-outbox-283270@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1 3/4] s390/pci: Use READ_ONCE/WRITE_ONCE for function
 handle accesses
Reply-To: sashiko-reviews@lists.linux.dev
To: "Farhan Ali" <alifm@linux.ibm.com>, linux-s390@vger.kernel.org
Cc: "Heiko Carstens" <hca@linux.ibm.com>, "Vasily Gorbik" <gor@linux.ibm.com>, "Alexander
 Gordeev" <agordeev@linux.ibm.com>, "Christian Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261221175948.925-4-alifm@linux.ibm.com>
References: <20261221175948.925-1-alifm@linux.ibm.com>
 <20261221175948.925-4-alifm@linux.ibm.com>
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
Date: Mon, 21 Dec 2026 20:34:23 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] s390/pci: incomplete fh rename breaks pci_report.c and vfio ism
  builds
- [Medium] s390/pci: unmarked zdev->_fh reads in pci_iomap_range_fh()
  and iomap update
- [Low] s390/pci: double READ_ONCE in zpci_cfg_load() and
  zpci_cfg_store()
--

commit d9a388250c1a7cd04a98ee3c61d93e5543ef64c2
Author: Farhan Ali <alifm@linux.ibm.com>

s390/pci: Use READ_ONCE/WRITE_ONCE for function handle accesses

This commit renames struct zpci_dev's fh member to _fh, adds a zdev_fh()
helper using READ_ONCE(), and updates zPCI function handle readers and
zpci_update_fh() to use READ_ONCE()/WRITE_ONCE().

> diff --git a/arch/s390/include/asm/pci.h b/arch/s390/include/asm/pci.h
> index 1ae90020d97b9..bf326329ed0a7 100644
> --- a/arch/s390/include/asm/pci.h
> +++ b/arch/s390/include/asm/pci.h
> @@ -156,7 +156,7 @@ struct zpci_dev {
>  	struct mutex state_lock;	/* protect state changes */
>  	enum zpci_state state;
>  	u32		fid;		/* function ID, used by sclp */
> -	u32		fh;		/* function handle, used by insn's */
> +	u32		_fh;		/* function handle, used by insn's. */
>  	u32		gisa;		/* GISA designation for passthrough */
>  	u16		vfn;		/* virtual function number */
>  	u16		pchid;		/* physical channel ID */

[Severity: High]
Does renaming zdev->fh to zdev->_fh break s390 CONFIG_PCI and
CONFIG_ISM_VFIO_PCI builds?

zpci_report_status() in arch/s390/pci/pci_report.c still passes zdev->fh
to sclp_pci_report(), and pci_report.o is built unconditionally under
CONFIG_PCI, breaking compilation at this commit (and git bisect).  That
site is updated later in commit "s390/pci: Report zPCI status without
holding device and state locks", but needs to be converted here as well.

In addition, drivers/vfio/pci/ism/main.c still reads zdev->fh in the
ISM_READ macro and in ism_vfio_pci_do_io_w(), and is not updated anywhere
in the series, leaving CONFIG_ISM_VFIO_PCI broken.  Converting all three
sites to zdev_fh(zdev) in this commit avoids both build failures.

[ ... ]

> diff --git a/arch/s390/pci/pci.c b/arch/s390/pci/pci.c
> index 283eac13740b5..ae08b9ad4535d 100644
> --- a/arch/s390/pci/pci.c
> +++ b/arch/s390/pci/pci.c

[ ... ]

> @@ -230,7 +230,7 @@ int zpci_fmb_disable_device(struct zpci_dev *zdev)
> =20
>  static int zpci_cfg_load(struct zpci_dev *zdev, int offset, u32 *val, u8=
 len)
>  {
> -	u64 req =3D ZPCI_CREATE_REQ(zdev->fh, ZPCI_PCIAS_CFGSPC, len);
> +	u64 req =3D ZPCI_CREATE_REQ(zdev_fh(zdev), ZPCI_PCIAS_CFGSPC, len);
>  	int rc =3D -ENODEV;
>  	u64 data;
> =20
> @@ -252,7 +252,7 @@ static int zpci_cfg_load(struct zpci_dev *zdev, int o=
ffset, u32 *val, u8 len)
> =20
>  static int zpci_cfg_store(struct zpci_dev *zdev, int offset, u32 val, u8=
 len)
>  {
> -	u64 req =3D ZPCI_CREATE_REQ(zdev->fh, ZPCI_PCIAS_CFGSPC, len);
> +	u64 req =3D ZPCI_CREATE_REQ(zdev_fh(zdev), ZPCI_PCIAS_CFGSPC, len);
>  	int rc =3D -ENODEV;
>  	u64 data =3D val;
> =20

[Severity: Low]
Can two separate READ_ONCE() loads in zpci_cfg_load() and zpci_cfg_store()
pass a stale disabled handle to __zpci_load() or __zpci_store()?

Both functions call zdev_fh(zdev) to build req and then check
zdev_enabled(zdev), which performs a second READ_ONCE(zdev->_fh) that the
compiler cannot coalesce:

CPU0                              CPU1
zpci_cfg_load()
  req =3D ZPCI_CREATE_REQ(zdev_fh)
  /* captures disabled fh */
                                  zpci_update_fh()
                                    WRITE_ONCE(zdev->_fh, enabled_fh)
  if (!zdev_enabled(zdev))
  /* sees enabled_fh */
  __zpci_load(&data, req, ...)  <-- uses stale disabled fh

If a concurrent enable transitions bit 31 between the two loads, the
instruction runs with the disabled handle and fails with cc=3D3 / -EIO
instead of returning -ENODEV or using the enabled handle.  Reading
u32 fh =3D zdev_fh(zdev) once, testing bit 31 on that snapshot, and passing
it to ZPCI_CREATE_REQ() avoids the mismatch.

[ ... ]

> @@ -306,7 +306,7 @@ static void __iomem *pci_iomap_range_fh(struct pci_de=
v *pdev, int bar,
>  	spin_lock(&zpci_iomap_lock);
>  	/* Detect overrun */
>  	WARN_ON(!++zpci_iomap_start[idx].count);
> -	zpci_iomap_start[idx].fh =3D zdev->fh;
> +	WRITE_ONCE(zpci_iomap_start[idx].fh, zdev->_fh);
>  	zpci_iomap_start[idx].bar =3D bar;
>  	spin_unlock(&zpci_iomap_lock);
> =20

[ ... ]

> @@ -502,17 +502,17 @@ static void zpci_do_update_iomap_fh(struct zpci_dev=
 *zdev, u32 fh)
>  		idx =3D zdev->bars[bar].map_idx;
>  		if (!zpci_iomap_start[idx].count)
>  			continue;
> -		WRITE_ONCE(zpci_iomap_start[idx].fh, zdev->fh);
> +		WRITE_ONCE(zpci_iomap_start[idx].fh, zdev->_fh);
>  	}
>  	spin_unlock(&zpci_iomap_lock);
>  }
> =20
>  void zpci_update_fh(struct zpci_dev *zdev, u32 fh)
>  {
> -	if (!fh || zdev->fh =3D=3D fh)
> +	if (!fh || zdev_fh(zdev) =3D=3D fh)
>  		return;
> =20
> -	zdev->fh =3D fh;
> +	WRITE_ONCE(zdev->_fh, fh);
>  	if (zpci_use_mio(zdev))
>  		return;
>  	if (zdev->has_resources && zdev_enabled(zdev))

[Severity: Medium]
Do pci_iomap_range_fh() and zpci_do_update_iomap_fh() still perform
unmarked plain loads of zdev->_fh?

pci_iomap_range_fh() holds only zpci_iomap_lock (not state_lock), while
zpci_update_fh() updates zdev->_fh via WRITE_ONCE() outside
zpci_iomap_lock, leaving a data race on zdev->_fh; it should use
zdev_fh(zdev).

zpci_do_update_iomap_fh() also ignores its fh argument and performs a
plain read of zdev->_fh on each BAR iteration, which can race with
concurrent handle updates and write inconsistent handles across BARs; it
should write fh directly.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221175948.925-=
1-alifm@linux.ibm.com?part=3D3
