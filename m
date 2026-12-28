Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798491849;
	b=Rnlxl9la5cY222NKiRzl8PxR+sara4QYiuMcVESqc4cODCfF0a9XhTgo/ee0e0PR36NL
	 OLIuGyxClcohBoIT5RhFBbQ++TL2XfADrp5y/9rXciUHTY7UtiUYLD7YI8T88Q/3jhH+w
	 fyKJP+96b9UhR2CFBpXv0H01IeL+dSWkieo/IoKm+uez7asAP6FNhGBgK5laCBL7QhH3N
	 W1jIwV4/WTXhdKF+1AZknpzZ7WIRJEd+BJ/OXTRuSSUgbpgbrLoQ+OpqkLutoGa/hulhY
	 INi8u40bzbAdm9OE+133bOyHf4mAkdgaXo5PvprNGqEBQGdv6teOM7MfvVNYvGA3knA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798491849;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=3s0CsD0hORI39x4C7NNMKbo3EWvAKScg48HOfRKFXm0=;
	b=3UgQ6G2N3FRQvlTugOaAumvw5OQYDgK7RPpcqlj7wFnVw/ueNxWgzIGeCNrbQhPGvyGh
	 I5dJFu2oZxoAwzE3Sl1DFAvrTONvB4ighplJjmK1v1lUBWbVQZcWvuC/bnWqWKketPrVC
	 jvAeoxgh0q9FmOg2zJUMciR3P6arcF6mWpMOy6WvmYzntVIdrkzs/4rlDdE57Fedav5Z8
	 97Fr5Df6EIEVu1lwhE5s4LPNsWiWYISGMfOLSC+5myXerjbvqrrnVMjtePs0fGvhqIGpD
	 cQRmb4087+cgkNaxDZi1LhLmzHVWB5LlPjTnnV2jZicn/3T9JRiKHqgILJVm13Ratlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FG6jwZ9A;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F46E606A31F
	for <linux-s390@vger.kernel.org>; Mon, 28 Dec 2026 21:04:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FG6jwZ9A
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C7D9F1F000DA;
	Mon, 28 Dec 2026 21:04:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798491849;
	bh=3s0CsD0hORI39x4C7NNMKbo3EWvAKScg48HOfRKFXm0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FG6jwZ9A6ahLKieV2BPeHiYBEBlD9jSLblkKtuhQbt664Xb20tizK8AgT9Dq/gD7C
	 fwQs34MZGhDv2EwuOm8YaT1dU8oPaZJnw466JHlIvIawKqXV0X7k9lTbCeGR/xlOBC
	 Yt99Z6eefrcI9fP9ezzSpupjfezKLITwQ0ZrJGm0EQoJHpGuKywiCoBNuNL9peBw06
	 rIkg0vKW8NN5kw1SrbGtsIPWC8HEOgRGzG1TTx10QiVWOfOxnqNS+DSbPAZpEuYEct
	 S6px2AK7/3LmmhbYYGIv0vuiK8cgS3Pm3niEpBKWAlwS7p1vIyHvyM9Q47XoAghHhj
	 efye/P0PmV1Iw==
Message-ID: <sashiko-outbox-290872@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] scsi: zfcp: Take erp_lock before port_list_lock on
 incoming events
Reply-To: sashiko-reviews@lists.linux.dev
To: "Pei Wang" <wang-p23@mails.tsinghua.edu.cn>
Cc: linux-s390@vger.kernel.org, "Heiko Carstens" <hca@linux.ibm.com>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>, "Christian
 Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261228205007.69372-1-wang-p23@mails.tsinghua.edu.cn>
References: <20261228205007.69372-1-wang-p23@mails.tsinghua.edu.cn>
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
Date: Mon, 28 Dec 2026 21:04:08 +0000

> The RSCN, WWPN and port-closed handlers can request port recovery
> while holding port_list_lock for reading. The recovery helpers take
> erp_lock for writing, reversing the order used by adapter recovery.
>=20
> For example, commit 242ec1455151 ("scsi: zfcp: fix scsi_eh host reset
> with port_forced ERP for non-NPIV FCP devices") added a path where
> the SCSI error handler holds erp_lock and tries to read the port
> list. On s390 this process-context reader can queue behind a writer
> such as zfcp_sysfs_port_remove_store(). The writer waits for the
> incoming event handler, which in turn waits for erp_lock.
>=20
> For an RSCN, take erp_lock before walking the list and use the
> internal port reopen helper. For individual ports, hold a device
> reference across the recovery request and release port_list_lock
> before taking erp_lock.
>=20
> Fixes: ecf0c7721b10 ("[SCSI] zfcp: Replace global config_lock with local =
list locks")
> Signed-off-by: Pei Wang <wang-p23@mails.tsinghua.edu.cn>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228205007.6937=
2-1-wang-p23@mails.tsinghua.edu.cn?part=3D1
