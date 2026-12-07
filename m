Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796665196;
	b=Ne7B5GVTEmDb/4EZ7ZX3CvLACcinP4imy8q4E9JaYhMp1Khhv3e6Ti+fP3Lnqg6owPs2
	 M1r78ME7QabhqdjEPUBbtkNuuLYswVwl1lA8A0zBOZ/z3B1Qy86d56qO1PGgMvHhibhxF
	 02GaaHGBPpimKJIrAyDMIUxmMUeZdx4RanwJSZvZkqvP9QF3QJu9vSm/5GxXpFTCJu1ZV
	 oYiMtaIfLME2HgaJCjgNce4TagB9IAkkAfWnFtcNnV6T81zWjPeUY2GTY4XOD9SvVpc3y
	 JGPDeHg91D2eitzt9j93Dbm1P3dDm5H2i1momMjNa+3fNRPhX9EsokCEqCS5U/EQMPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796665196;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=g3OyJ+iUu4o++pkb9NTe7LKLcYjchWPBISECM0BLvYI=;
	b=pjNzF+gYslrcq/Bn+nF637l8rnvkkLHWyokoPMmTqK8E+MQu8M8uhVACdoZXmCuU7JuC
	 a75b/jHqS3iNMzXBqzoSq5OTn+Tj5F2yeS1ydcTADQ1vT0Gf9CAIaMjR7YCPiwIZGB/r8
	 uh60YONhmqtkZei/jH76IzkDSiTJWOCJ1UtOIGYqTM4e4JzFi64qVUDP5pb1CPP0ugtl7
	 X500mNd5ANW81Ut+nqPbQEdScswgkAs+XeezBgkCshVD2TwvarH7LrHHjyAyEpPx16V52
	 X7M+IjlpMEAANd8DeyVPWiMPfPJSQjV9gcI4ksBBianAp0+PLQgB260iE6JHTz1ViKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QkUx1ULa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F2BC606A31D
	for <linux-s390@vger.kernel.org>; Mon,  7 Dec 2026 17:39:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QkUx1ULa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 139C81F0093B;
	Mon,  7 Dec 2026 17:39:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796665196;
	bh=g3OyJ+iUu4o++pkb9NTe7LKLcYjchWPBISECM0BLvYI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QkUx1ULav5odhVmCvUzt/MzN9igTnaEhlQeBiuRWIvuP/LgZSnbG7Qt/+57SSr+OU
	 sT0VTpWfvotFN0mR9Fy19Qj6Qogjfa9TTHlGthZYx1fnf2OVNtk1cXh6Tr6w4hGKKw
	 vTKlxqWwHVhU9wOAgnzEcTf5vTzT1xHYNNINSMQJPk4FS+X/5fFgBzl5NYcKpXexYu
	 1oW79JK+c73uOBmgOANqgyTeq+TBvGMXmiO6YpV7LG+paxdNTsGotwd8/OWj2QoSQZ
	 fdfHUcNZERgA9Ny3kdENcBfqUs4W1gtFjYITeruPIilr+WUBLPiqLyjtEfTqZrCDzV
	 HLCjOWrXTiZdg==
Message-ID: <sashiko-outbox-254632@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] s390/cio: Don't include <linux/mod_devicetable.h>
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?VXdlIEtsZWluZS1Lw7ZuaWc=?= <u.kleine-koenig@baylibre.com>
Cc: linux-s390@vger.kernel.org, "Heiko Carstens" <hca@linux.ibm.com>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>, "Christian
 Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261207164307.976653-2-u.kleine-koenig@baylibre.com>
References: <20261207164307.976653-2-u.kleine-koenig@baylibre.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 17:39:55 +0000
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list

> The consumers of drivers/s390/cio/cio.h only use two different
> *_device_id structs:
>=20
> 	$ git grep -oE "\<(acpi_device_id|amba_id|ap_device_id|apr_device_id|aux=
iliary_device_id|bcma_device_id|ccw_device_id|cdx_device_id|coreboot_device=
_id|css_device_id|dfl_device_id|dmi_(device|system)_id|eisa_device_id|fsl_m=
c_device_id|hda_device_id|hid_device_id|hv_vmbus_device_id|i2c_device_id|i3=
c_device_id|ieee1394_device_id|input_device_id|ipack_device_id|isapnp_devic=
e_id|ishtp_device_id|mcb_device_id|mdio_device_id|mei_cl_device_id|mhi_devi=
ce_id|mips_cdmm_device_id|of_device_id|parisc_device_id|pci_device_id|pci_e=
pf_device_id|pcmcia_device_id|platform_device_id|pnp_(card_)?device_id|rio_=
device_id|rpmsg_device_id|sdio_device_id|sdw_device_id|serio_device_id|slim=
_device_id|spi_device_id|spmi_device_id|ssam_device_id|ssb_device_id|tb_ser=
vice_id|tee_client_device_id|typec_device_id|ulpi_device_id|usb_device_id|v=
chiq_device_id|vio_device_id|virtio_device_id|wmi_device_id|x86_(cpu|device=
)_id|zorro_device_id|cpu_feature)\>" $(git grep -l cio\\.h drivers/s390/cio=
) drivers/s390/cio/cio.h | sort -u
> 	drivers/s390/cio/chsc_sch.c:css_device_id
> 	drivers/s390/cio/css.c:css_device_id
> 	drivers/s390/cio/css.h:css_device_id
> 	drivers/s390/cio/device.c:ccw_device_id
> 	drivers/s390/cio/device.c:css_device_id
> 	drivers/s390/cio/eadm_sch.c:css_device_id
>=20
> drivers/s390/cio/device.c includes <asm/ccwdev.h> which provdies
> ccw_device_id. So including <linux/device-id/css.h> instead of
> <linux/mod_devicetable.h> is enough to keep all drivers building.
>=20
> The change passed an allmodconfig build for ARCH=3Ds390 and brings us one
> step closer to the goal of removing <linux/mod_devicetable.h>.
>=20
> Signed-off-by: Uwe Kleine-K=C3=B6nig <u.kleine-koenig@baylibre.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207164307.9766=
53-2-u.kleine-koenig@baylibre.com?part=3D1
