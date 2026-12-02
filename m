Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796233457;
	b=Iv1F8UD10Bmktn531cuFz7um4pg+ts1hy3Vad3+GuERZsZjEBVqGY0iprg6rV9EYykFJ
	 ct7th68W/M/LabhWAYCsVvU5E9X+U6R5+LsBQG7o2+Zkl/Lv4NtF8k0/37naAbzfx1hU0
	 4MxjOZnbx0u6Mg83Ff++k+yKF1N9bI7oaRdd7PW2w0Nx9cNSiyegSJ8r+jD+Rzyew5hgN
	 21qcHvJhwZ/AETHidDH+JjrgEt5Jqg/Mn4l/JwqhvuHejI+g+VQn0MGwIuK2AR9uZrIQQ
	 M3ga8a2oJobA1FGzlZ/1JGpN6Kde+mDMd3YD3ZQoB9g5uJ4kGRoRkJrrjG5X6bayfVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796233457;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=nXSFdeUnvpc2ajabFyMGXxdpAb5+tqXn7SjOtCtU/XQ=;
	b=i3VoKcBe7CqPBMo2pmniWc//lzvkgnGl9mwjyi4II6lXt2oeLFZ3sigE5VR4zd9uFRcc
	 t91nvZY+SLE65062whQuVZIyxhSwihzRFxJmdfBaJU3VYMesHg8phW8QfvRvNdscYOF8p
	 4c0qFKLgNSV5KiA3Mr5uec1GDxOKTJ9+XogHdoAH5vUvbdJp5tqjJMgW8R35FnYmJtcqO
	 RMg7pfPTHOn/jX4dHTF18CthHwRX5VsnKc/vk5vZPaH3sltx3fxVgRmw6f/Co/AIJNSy8
	 HnknoIPNJKs1O50iY0cEf5yvIx6SNX9ToJG1oyzyQuLVaJNqFEK3BwcUM2NKGDAocdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BdzXbPEn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3540606A322
	for <linux-s390@vger.kernel.org>; Wed,  2 Dec 2026 17:44:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BdzXbPEn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1931E1F000C1;
	Wed,  2 Dec 2026 17:44:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796233457;
	bh=nXSFdeUnvpc2ajabFyMGXxdpAb5+tqXn7SjOtCtU/XQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BdzXbPEnZ8vogb94myyU6T9rFC1MUcuK3qXpo31Afe2ly1ufnTr49dS8we0I81+Yb
	 ADfwWw7gImNiYQDNbS4Y4XqvJ3Ll3C/RTyAoU6sL8Sa2E5PyDn75jfHgzBZLBv3BI7
	 WsVEqs1h0FXDcb1ALJrO1tG0ptVzJEDyB3/CGsjKTnhEptbvcBHqVx+QnMSxYRlDS+
	 MWO5mDd6cRGONY+dYTyp/dO7iRsDtF4Gh6XP19nNrPMOR2nJqcy2U9mnu7e2qjt58n
	 pF7fJi6D0uIIDAyWj1XsdM2pZGlV0CNUwwNLrAEOkMiREMdATxQPctq2wODUCb48BJ
	 XO8uPV+/6Dr1g==
Message-ID: <sashiko-outbox-246388@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 00/18] lib/lz4: stop forking upstream LZ4, vendor it
 instead
Reply-To: sashiko-reviews@lists.linux.dev
To: "Michal Wilczynski" <m.wilczynski@samsung.com>
Cc: linux-s390@vger.kernel.org, "Heiko Carstens" <hca@linux.ibm.com>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>, "Christian
 Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261202-lz4-vendor-upstream-v3-0-a53bffa82fbb@samsung.com>
References: <CGME20261202173344eucas1p2391f624bfb2029b6da47212f5be17c65@eucas1p2.samsung.com>
 <20261202-lz4-vendor-upstream-v3-0-a53bffa82fbb@samsung.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 17:44:16 +0000
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list

Sashiko has finished reviewing this 18-patch series:

- Patches 1-14 and 16-18: no issues found.
- Patch 15: skipped (not reviewed).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202-lz4-vendor=
-upstream-v3-0-a53bffa82fbb@samsung.com
