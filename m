Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796846524;
	b=RRGnCsAQvOVi+IPvtWzbZf8skgBTnnf15CbGV5GcwKM6+V2o0orgl91zp1BydGV/yj/8
	 JgvEBaaEruqMM0JVUGOMUSydSnQIvstmz3fh9cw792lv7pOT+9gpOrH6VlUN31C1895vH
	 GvoFX5+d/inRd0ElX4ajhIrOgrvm9Ow3n3pz1tS2yDLRL1Z/6uJI/8gfYCO4TQ4HzbEdb
	 D5rGiDk/5zAmJ0qCEmaW064J7BSlZzr7wJx2QfwTUPAHzPX/BgCgKXtCmmPAv+qwnpjRF
	 Z4ddFWkDh1ds/G16KC3u7aq2wh3H15CvNfbs3HOgrkpBq+KMzkbysJWABd06Fltq6OA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796846524;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=biIthnYbvrf1rWNIK70/WE7p7vkAJmxYpk2hs8QYVtk=;
	b=O0hNdrDEcuDb3nqOpIQqbdYsglCcjRmEPMFe+JjEsaTfWq246RZC4JZPeVKfp1ELdP+H
	 ywx7Qsg+FpVrSAr8mhNzeW17txrXHmx3GhWlptLSRgaaZIW3BI6UzA9Htqa7MSkCQClf+
	 MTOf4KkJ1Hf4qSgTc7RoGmxFxqfkpohM6r/BRniZ8ijgYs9WXKxzBLY00I908IBEI0V9Z
	 cQmKR/cy7+CWxkRwxmjj53ht5Kk8Z2MU2kYIfr4CLlHGSnYdwxnLRbLi6iqUE36mw8sCJ
	 2nmPxIRHGXk8wJ9gI3DjqStI8UoMbPJokyJtoSRJWLo62RBhDtmla71IZ7VweKQToug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OE8M5Yzu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 804D9606A32A
	for <linux-s390@vger.kernel.org>; Wed,  9 Dec 2026 20:02:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OE8M5Yzu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D96661F00936;
	Wed,  9 Dec 2026 20:02:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796846524;
	bh=biIthnYbvrf1rWNIK70/WE7p7vkAJmxYpk2hs8QYVtk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OE8M5YzuWiZpfmWE8pwdEq5fhXUxBxPwR6ydeRdeJNIiHozSuvt7byuW/RtAHffiA
	 CEtawPejzSGsM2zvlLyNQdz5yoqNnn6l45BHMrEjYy4XZLsmawrc8TkPMCgpQHAbia
	 AhBYAT+tWA3YmRYFJttg+Tav0TaXl71OXH+/W3imFRXE1kr+UQS1BpT3V7/D4jbMIK
	 otCLigfIJv36N5XdsdpZ6XkkOuNoenP41ngNK+5qwzYSF6hmJqY2knjvHoF0HMei0H
	 PZbVsu3bswINzZSejdTSQpSARMT0GevG3yIVJ+2wTeHhzhU+475UsayyoiUZwFiGgF
	 pMNuXPhdTjl4g==
Message-ID: <sashiko-outbox-259579@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 0/2] fprobe: Use unique IDs to tell fprobes apart
Reply-To: sashiko-reviews@lists.linux.dev
To: "Chris Mason" <mason@kernel.org>
Cc: linux-s390@vger.kernel.org, "Heiko Carstens" <hca@linux.ibm.com>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>, "Christian
 Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261208213303.15984-1-mason@kernel.org>
References: <20261208213303.15984-1-mason@kernel.org>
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
Date: Wed, 09 Dec 2026 20:02:03 +0000

Sashiko has finished reviewing this 2-patch series:

- Patch 2: no issues found.
- Patch 1 ("fprobe: Use unique IDs to tell fprobes apart"): 1 potential
  issue (1 Medium)

A detailed review has been sent as a separate reply to patch 1.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208213303.1598=
4-1-mason@kernel.org
