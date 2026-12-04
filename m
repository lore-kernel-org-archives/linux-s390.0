Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796397943;
	b=E+mOAyLV/ceL6CP9LiWK2KKMkv94HO15WVTaRYsU361g0yivWnzod+Cx2FTmZ8KhZqhM
	 5Upd3olKiWgDZZUi76bRHfAsaxPudwqaRDCOBU5xFR15f703MWCNeAWrysE+6f+7S7kaq
	 d11biEtS0nDc8dMaqCzoxEIx/OZ459zU1CmMnK2N6QM4VP81HqucS+J4z9hWi2KTktib1
	 OxWghsLPY+ep61dtl4U8xauKwaSu1H3QoTj8J3DUzvCdB3F/N895CRmEX4xhb7SKM7szy
	 8wPTGukjg6DE2OdXdtX0IxO43mMcQZTDltRp3RlR9IqYDyigMjanJzn+hpOci+5vR0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796397943;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=ExZ8GAQei+pWddLzY4MifeeHLhJffaE1lMyNaavsRwc=;
	b=kFKa5HEK0JQjRbtEo+Yq5a5bseMOGmjzF0GQwLiM3eXDWfuXEZt1qeotMUkJLv8ArJWv
	 fZsFrWEcBbl73CeLxKxtTbn2IhH4UV1LWBRHvJ9C8W05xlKsMMPN8YpDoQEpWSLycvzkm
	 NfxHmGSpyUo5qUzQSOwH6M0mQlbKNAvq16KIf6km0/ScCZd/bdRjoj9tgjwVp4ld/K0ua
	 N/Dp3BrAlssr4/RVOvF4JaBCglEszplwahyO7D5omp+fCrJZ+alXt5lOOChpgx2Pjr0+N
	 kQqiv2QZjGAq5mON7vxBfOLHIupAGW+uPfg+HCUXPsvLjbMy1sPHAvI2do8odwqYijA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ndg3TR8r;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D6A1606A335;
	Fri,  4 Dec 2026 15:25:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ndg3TR8r
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8887E1F000C2;
	Fri,  4 Dec 2026 15:25:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796397942;
	bh=ExZ8GAQei+pWddLzY4MifeeHLhJffaE1lMyNaavsRwc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ndg3TR8rM+PDhNzxqIqVcigP5SldLlB4Yo0Lt12kNvi036ICKnSggu9iesCyP0zP0
	 M9TqKhFP8U/frSiu3Jb00/57b1TBzC1FG4hzYWm5O0B8x9A2tXCco2DyX658eGKu21
	 fGqQzaQCKuEyRufXoCzUTpGMnBwtcTrt1XPJFEK6w2Z3CaY8D3U5OvGdASMxJoaova
	 M26av+RcZtCIOn+O5/i1SvITg/mj4wv5P7WHJPYADPM8xsG0iBIQQzO9XYYuJFK1hd
	 /xScU4a2FRokt4ypkfHKpn4JCK7zpOrPEunJ7wqFAz0p1T2bp8bcVfBLs8N2oloS0Z
	 yBmO1PPPwwYDA==
Message-ID: <sashiko-outbox-250092@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 0/4] PCI: Fix isolated function probing and enable
 ARI for s390
Reply-To: sashiko-reviews@lists.linux.dev
To: "Niklas Schnelle" <schnelle@linux.ibm.com>
Cc: linux-s390 <linux-s390@vger.kernel.org>, linux-pci@vger.kernel.org, virtualization@lists.linux.dev, "Heiko
 Carstens" <hca@linux.ibm.com>, "Vasily Gorbik" <gor@linux.ibm.com>, "Alexander
 Gordeev" <agordeev@linux.ibm.com>, "Christian Borntraeger" <borntraeger@linux.ibm.com>, "Michael
 S. Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261204-ari_no_bus_dev-v6-0-855e75237600@linux.ibm.com>
References: <20261204-ari_no_bus_dev-v6-0-855e75237600@linux.ibm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 15:25:42 +0000
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list

Sashiko has finished reviewing this 4-patch series:

- Patch 1: no issues found.
- Patch 2 ("PCI: loongson: Handle missing function 0 explicitly..."): 1
  potential issue (1 Low)
- Patch 3 ("PCI: Fix isolated PCI function probing with ARI and..."): 2
  potential issues (1 High, 1 Medium)
- Patch 4 ("PCI: s390: Handle ARI on bus without associated stru..."): 3
  potential issues (2 Medium, 1 Low)

Detailed reviews have been sent as separate replies to patches 2-4.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204-ari_no_bus=
_dev-v6-0-855e75237600@linux.ibm.com
