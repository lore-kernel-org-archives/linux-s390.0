Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798579489;
	b=pOwD6tpUrf939OGwr0BZ0XETEEIxFNeUUZxXs2ozigE930aS3aQkunKDlMj926+0Zk5T
	 IChLJfLWb8yllb8qi8eB3daodjoPgFL/aY+8wx0wza01YdEjPZKHehWMGLITFLQwEGalz
	 BhZu0akt3dO8etPyAjg+hwx2krXP+R0khjifwQvXuhj32L6DKdSUw8ha+J3JRUAmUEleZ
	 ibRbOGjiNoiYJNM22QnfveHhgcCMndnMEZzBFJJeE8lV8WZ/Qk1x6izQExCGnbqWrhGmK
	 NuVU865O+ys0F95QjaRjggj56EIugrVsOEA8Q1qD90OV1HMXyygR0toQWORGdrghP2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798579489;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=2fgwOiCQsO2F22kLKE7cdeOm2vyeKpWUW36ptRY5EPY=;
	b=yOYj8FPAPJrvdz6CrwBC/jIL57B3cBgh/HL7dpl3w16ycYAYXpnpo56PP5js7zchc1sT
	 RTUF8vIVBarrgl7MrBvZUCb6FheXw5jHNoi8RPwNvQETORUFLGLJjPubp1dK3JLk8CbCi
	 p8bRqO8yrl6biqCsg8OAaIKfFMKWPze2SBaV/lH2jUpOzQ/27xhPYhUDe3Ys/dFH9ImTM
	 1n02oDlijGmI/MBdDx5BoKjqI7qh25n+M53Nw61SilYIxoZrugX9DeRpUcYA96MdfiCXL
	 4vMwK84aSyA0Y6gU+6QJNdEj/sbtN7h9UMrB1UGJ63dcwYdmCH7Lyj2uvl24vwaw5Iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=dNyqVZNb;
	arc=none smtp.remote-ip=209.85.219.72
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C331606A335
	for <linux-s390@vger.kernel.org>; Tue, 29 Dec 2026 21:24:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C331606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=dNyqVZNb
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-926551e1f83so93433616d6.1
        for <linux-s390@vger.kernel.org>; Tue, 29 Dec 2026 13:24:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798579488; x=1799184288; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=2fgwOiCQsO2F22kLKE7cdeOm2vyeKpWUW36ptRY5EPY=;
        b=dNyqVZNbAz617+T3au29mTinBO2UtQq+0m7d9bKm9xQB30mMssRiSnhgbjRhjtuDYI
         CI/S7I5EcDYhFEWaVAGiudGAZpdt/pSVRZde1ZtzTcwiwyxxmwOSsFFvSTeTPuIn37KV
         lorsxEvEocSms8PXWTv2q70jzRh8WHNnUR8+j8uEQd4pgJlfyV6MA4+tkhKRSBCN20Q1
         hSCYGeZu3I9tCmqK7hAt9snNbwalaQAiVVOu7njUHFM42aHXv20Br1o1BDh+69dlgCO/
         jKFIY4wc8ZeotF1USKTyy77SoE6ThGwcatLNgIMYKI6OwNx14XqkiHMOr/Doduw0p1mu
         /Qpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798579488; x=1799184288;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2fgwOiCQsO2F22kLKE7cdeOm2vyeKpWUW36ptRY5EPY=;
        b=hyB2yfORfEaGtb9E9GaumUYN2pJTOfRXOR5EPMx34AIE8PpMkyEeZdcTYTe5SX4LuX
         bM9w3k7tE+Up3D3UxjoRk15d9lxS6RehDWwV/Sif4eMzG4zgvHermCByixAt8TBRtJ9c
         TMuH8hZ9/fB4TipUyWi+raLa/qJqsPcn/VQO6XC3kDxmrITA3GIyAIZ+H1anWYEAFb+X
         c32m49pRPzsQLAjK4v573zc6llqRm4Wv6U4rD99+kTUX77EKJpJPzcoSfIrPEtEWHt7Q
         rv/lcxuIzZWurF6TmIcPoPg+HGxsKesAFbIZjz4ZdbqZLkek6wSitpjw4SKnKScsyfco
         iGiw==
X-Forwarded-Encrypted: i=1; AL+hErEpaBmGD76pTzL8s6FTjV+HIB9A9Dzw1pPm321JjAgbnjhcurBXUkxBxC7aSXeJKJOJkA1syUyfipmh@vger.kernel.org
X-Gm-Message-State: AB4q+uE4VW+h1NuVgkjCHl3pWWcsS8moSNIa6cEiHIoamJLcVHi+t4di
	EQgcfz7yg60tewylTYDorJ3kpvs//ZxF04Ayeb/g59zCwwMc1zrR6zUw3+LD9rZQpeaCInUaLl2
	+2BTh/eRMDQ==
X-Received: from qvbpz9.prod.google.com ([2002:ad4:5509:0:b0:926:8931:49e8])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6214:5a07:b0:926:5618:fde
 with SMTP id 6a1803df08f44-92656181376mr387048946d6.38.1798579488044; Tue, 29
 Dec 2026 13:24:48 -0800 (PST)
Date: Tue, 29 Dec 2026 16:24:47 -0500
In-Reply-To: <179798488711.179043.11383135053382852375@kernel.org>
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261219-b4-disp-2c508754-v2-1-7895d7e943a4@proton.me> <179798488711.179043.11383135053382852375@kernel.org>
Message-ID: <willemb.1982c9244e0b2@google.com>
Subject: Re: [PATCH net v2] net/iucv: reconcile the socket state when
 connect() severs the path
From: Willem de Bruijn <willemb@google.com>
To: netdev-bot+sashiko@kernel.org, hexlabsecurity@proton.me
Cc: kuba@kernel.org, wintera@linux.ibm.com, edumazet@kernel.org, 
	pabeni@redhat.com, willemb@google.com, davem@davemloft.net, 
	hidayath@linux.ibm.com, netdev@vger.kernel.org, nagamani@linux.ibm.com, 
	linux-s390@vger.kernel.org, horms@kernel.org, twinkler@linux.ibm.com, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

netdev-bot+sashiko@ wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issue(s) to consider.
>=20
> Critical: 0 =C2=B7 High: 1 =C2=B7 Medium: 2 =C2=B7 Low: 0
>=20
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>=20
> - [High] The fix's correctness argument ("Once the sever has returned,
>   the iucv tasklet runs no callback for the path") assumes the socket=E2=
=80=A6
> - [Medium] The commit body understates what the bug does.
> - [Medium] The patch puts sk_state right only after iucv_sever_path() has
>   returned, so a CONNECTED-with-NULL-path window remains.

PTAL at these findings

pw-bot: cr
