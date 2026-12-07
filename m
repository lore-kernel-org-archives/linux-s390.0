Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796680842;
	b=w4rK0PtapPmA5JcQBU6j74sVQAS6e8875+bJz5Ppz8HhDP8nFl+GJPk8KXGk/vy0t+Fl
	 BaA3fVtQmWscx+O0hh74Fqx8GkzU9v7UoFSO9KM8Q0Y7yO9nFHteHHlcQPbQCj9SOqI6I
	 V56mRS2JN+GNpWzgW42ztt1fvyRkiZtR1enVgCmuYMhJxZfY6TmAayOw4NIFC/JYyUZ+V
	 vFp2xLeJ74f0Fl1b+FRuJIavcTUSQjoyCRO2LAC5VzrAVghs199456yC6exRKB+G5aX1s
	 WJkcNz1jWzY0klQpp2e2ynizCSpsBwFQZIyNtVyxVtplOQbj8qyX3ZpR4O6ItKYSG1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796680842;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=S0Lkpmp8PGFXaNvwp1vrUNW+9yZ+E51OhDbt6yyVW1E=;
	b=Zv52haWPEG9jrPhNpaMh/btDiVYuXHaR2OEWtkellhPxf4d+gDTwIpTAC9lB8W2ngd1l
	 rZvYumRA/uS/qSpQb7D56arcQMsdv8jp/1drxhYnOWAzN/4do6SdMMjrhW/7F4Mh/Bh2s
	 XvgShwzA4mJKcii/gKNCxWlh1sPnvIuk52lFc4ME3dDJjqI32eDy5jKD0ep/YNAKeYANa
	 aBv/x8g/zECukVWJpW8iDtsl2ewWSn5r5hgyy5AFaylrM9ll88WjiWLWjRnsFjTPiLfVM
	 aL31L83VPSEhwHXgiVkRrjB1Df1pWfR+d5FLs3TLkDjUIUTD2HYV4n+1aABu7wUNL+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UHnWWX+5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AD05606A31D
	for <linux-s390@vger.kernel.org>; Mon,  7 Dec 2026 22:00:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UHnWWX+5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EECAB1F0093B;
	Mon,  7 Dec 2026 22:00:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796680842;
	bh=S0Lkpmp8PGFXaNvwp1vrUNW+9yZ+E51OhDbt6yyVW1E=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UHnWWX+5FBOcTwyROcaxTtgVUAv4wl4LSFhY+hWQRVGRJ4P9rLyl2wD++/zP/1LRl
	 f70yLNLCAVy4jxSBkFnaEM6vSGGpWTdnagYZor3lLYhEwbwNvcz6EW6pVh0hpAi4Fy
	 s+koea272kbrAd8iWnTNb+lSecGWhvuYPsUlB+T/CSlxifHhr9SnW6K6WK2gtrVzc2
	 dRaegSuxdEpntBT4yTTyi3EyfDX97tICpvnnz39Ksd5l/y/N9/z4AG+6h3NAIJ/gHQ
	 2VWTr+gJHhuzPdvqGI1qu40RYIOWflqW/99cREiifiZgZHc6ZDoC8lC7jWDoJ1YdHA
	 +OlrGgtlXbgDA==
Message-ID: <sashiko-outbox-255227@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/3] rethook: link the node before replacing the
 return address
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yifan Feng" <evanfengff@gmail.com>
Cc: linux-s390@vger.kernel.org, "Heiko Carstens" <hca@linux.ibm.com>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>, "Christian
 Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261207195038.15302-1-evanfengff@gmail.com>
References: <20261207195038.15302-1-evanfengff@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 22:00:41 +0000
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list

Sashiko has finished reviewing this 3-patch series:

- Patches 2 and 3: no issues found.
- Patch 1 ("llist: add __llist_add_ordered()"): 2 potential issues (2
  Low)

A detailed review has been sent as a separate reply to patch 1.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207195038.1530=
2-1-evanfengff@gmail.com
