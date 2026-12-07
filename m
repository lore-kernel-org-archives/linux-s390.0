Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796671685;
	b=mK6v3LnT23e3kbG0K+LG4oLevR+p3rLTYLtVb24lojF8/c+yv4tMr54aJyly7qezuQti
	 4xzs+3BFFX0FnP/THJGNgmf35lHv0e0VMetTihlmXUe/mcIrIITZcZtxSLrdW2X+AlJkz
	 2+NmxXPArXJMGMOo9UXl/vFTj8geqLa+1WoVNneWX3/LPtnMQX4s1rvd7JslhtCuwbZDy
	 HYAh4ebwN4BQvT7xUWtivJsQeXPzWRzKZ/70dBLmqymTNgkGBZUXYfuJ75ykfRlXb95qn
	 41VdIegLhP2D83pKRegJiOYHtwUxzdnqP4g006PXWJEcBgzrANO0HCKPaPEIAkhVwLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796671685;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=B408cHTz1bw+W+BgErTHUwFt/bVZLC/akSQq4wmyRYw=;
	b=HaZuaccdtvwyiN7tT6ytypEKAof+nkiHoJVBP5OEpd0CXhTUjVV1gdJRrm3FW0mOdb8Q
	 90z7xwxDf9547H/dinvvhV9k+/UquRIQGdN97fSUvlIr0Q33M0O65HU7z+WqzQZWjrufu
	 s8s/T5l1PzlqU14e/yF5ZiBjwGJu8UbGjXGHuZNiKK9jBB2q3P2OSiPw1hK/xyhinmjje
	 RyB9cV8YzQ1xmjjzsmlJP9hxvcb3uHMD2tv4+oGZS2x3t1DLom+VehiT2xXwSdYpOv+XV
	 QuM4T6rTIuGh0YkAt9r2HveOCGRYqQvEvEKLo3zPBp99cccBJgty4X802AWqrgbQqLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GX3GZKQz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A193D606A31D
	for <linux-s390@vger.kernel.org>; Mon,  7 Dec 2026 19:28:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GX3GZKQz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 453FC1F00936;
	Mon,  7 Dec 2026 19:28:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796671685;
	bh=B408cHTz1bw+W+BgErTHUwFt/bVZLC/akSQq4wmyRYw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GX3GZKQzo1hvgJ9lggo5fnLTtdAwtyxaWEyy/C4NplMcq+3gtpRhhbofMuO2rkUXV
	 JNpm3fA0EaA/g6Xry4n75CERG2P4MqfT+HEQudWClqRZ99GStNzokZ8qsEoorQoPSN
	 v7vjhkp9FHXFWHjWTeyht/oXd3goXa8cZR8eGmtfLdjwLIeIYmapqYBYVODSk/rqdC
	 murzXFtqKS33acUxLo/+b7XGW5Pp+ALxCE+YXG27U+m5Natpq11g1euSNX9CznsnxG
	 o1hTbZD2Ul8ldE3DfEa26C4LlMuygJuINLcg3/0Y/gat8MGG8KFvsCzbzpwCsMqT94
	 9+HPyRzC9OphA==
Message-ID: <sashiko-outbox-254883@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 0/5] KVM: s390: Even more fixes for 7.4
Reply-To: sashiko-reviews@lists.linux.dev
To: "Claudio Imbrenda" <imbrenda@linux.ibm.com>
Cc: linux-s390@vger.kernel.org, "Heiko Carstens" <hca@linux.ibm.com>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>, "Christian
 Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261207170946.56593-1-imbrenda@linux.ibm.com>
References: <20261207170946.56593-1-imbrenda@linux.ibm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 19:28:04 +0000
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list

Sashiko has reviewed this 5-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207170946.5659=
3-1-imbrenda@linux.ibm.com
