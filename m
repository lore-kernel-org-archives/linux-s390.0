Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797881755;
	b=MidTVbmIAOjL3BJXODM7z8d2faY/cUloLiOkfyWEafLj8ciKDG/c92ID4hy2uglq7Dye
	 OnjXaMK9Nc0P4FM27hR/Oxy77K/5jNtwqIKba4K19sy72yq34gSr7uWMyjrwODFphhSnc
	 db+38A+gNtzbdCq+cI9UMkuNI3Rj3RLnhF472tyYLgUx8LS62bpaiJxIijlILjVCU8/cF
	 SJBaBU8wIpBpm8hWckt9A2setIECdiUW7YEaXzKi4+1zhHnIDjZK4MkZIqZsLk4Lf4prd
	 DZDMWgTsCWr/w7nN/utzwGRY/tNwLMRODY1vuE4/xnMvKm2aADegrxMyW5yD05tAQoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797881755;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=6NOLbHY5iHxt88n5cPWRt4mdIvm9Fjh6xQKLRmGe04E=;
	b=lTcQ9ugY+0Eg+IIhZt4GmL93o+yafMBo6+G/RGrxK3TasaxJxAPJHDzWaZKLDI3SGcaK
	 b+pQ+Kjv3HWKc0yyNymtaLa5cETp0oxpaF79ql+wEAdlhUIu6C2Yb7dOUvCQcJ6yKMmbR
	 ZmGCsg04iqSibX41uZEgS3R7pdelRp5vMYELFizHvkROFG/o8hKBaXZ9b3VaThyWW/H9i
	 ltK3HqTPYdOKgt+zjLdWEkx4g0NnWj7H9CXKFpcU+3q/uQK9BHMkt1tXHuTBN0WfbeaBz
	 tHp4jD/T85+3EbPopicm623qTxz8vOCaZ6JdPI/lGuYpcnlomjuJYvI1NmQCSrAcibA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="YyUwf/Cn";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B4D1606A330
	for <linux-s390@vger.kernel.org>; Mon, 21 Dec 2026 19:35:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YyUwf/Cn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8E0591F000DD;
	Mon, 21 Dec 2026 19:35:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797881754;
	bh=6NOLbHY5iHxt88n5cPWRt4mdIvm9Fjh6xQKLRmGe04E=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YyUwf/CnrXIgLnsiaX2mZLZ47kqovYbdgbRbKik9B0n3Vv5NTlX69hR66xVmarUvk
	 R9hS+M4woNgvxs7+3RIkA5aGF2MVivhxZ89GSCYI42W65RIRlhoVvcNVhPgxdPFOQf
	 NyaY8JQoD0jyDYaF2RyhfyVtyx/QCkv8CxgqvwrN97cHpqs8chPHuSkYdG5PKC4bOD
	 vfz8RIiQSiVytV/ucAceVylH/UtEmP0pGU+mejWMTu0N4SF6FqM0fnkOPcV7FCsRvV
	 9SVJQNp5hl3ATpYTux9MAs/9gxOiwnmpY986NExyM1z60vPST0FY4HZ5ky4c6MtYIs
	 BHd1S3nB7SyQw==
Message-ID: <sashiko-outbox-282930@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH AUTOSEL 7.3-6.1] net/iucv: Add lock nesting annotation
 in iucv_sock_close()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sasha Levin" <sashal@kernel.org>
Cc: linux-s390@vger.kernel.org, "Heiko Carstens" <hca@linux.ibm.com>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>, "Christian
 Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261221171316.1184659-926-sashal@kernel.org>
References: <20261221171316.1184659-1-sashal@kernel.org>
 <20261221171316.1184659-926-sashal@kernel.org>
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
Date: Mon, 21 Dec 2026 19:35:54 +0000

> From: Alexandra Winter <wintera@linux.ibm.com>
>=20
> [ Upstream commit aa5ec571b93ff8a8d7c0716d6a70b45c02756263 ]
>=20
> iucv_sock_close() acquires lock_sock(sk) and then, when the socket is in
> IUCV_LISTEN state, calls iucv_sock_cleanup_listen() which acquires
> lock_sock(child_sk) for each pending child socket. Moreover
> iucv_sock_close(child_sk) is called on the pending child sockets.
>=20
> Avoid lockdep warning by using lock_sock_nested() in iucv_sock_close().
> Split off __iucv_sock_close(), so iucv_sock_cleanup_listen() can call it
> without nesting.
>=20
> This is a missing lockdep annotation - not a real deadlock.
>=20
> [ ... ]
> Signed-off-by: Alexandra Winter <wintera@linux.ibm.com>
> Reviewed-by: Simon Horman <horms@kernel.org>
> Link: https://patch.msgid.link/20260910162919.2100124-1-wintera@linux.ibm=
.com
> Signed-off-by: Jakub Kicinski <kuba@kernel.org>
> Signed-off-by: Sasha Levin <sashal@kernel.org>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221171316.1184=
659-926-sashal@kernel.org?part=3D1
